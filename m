From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgit: take `postCheckout` to allow gathering revision and commit metadata without leaving `.git`
Date: Sun, 30 Nov 2025 09:16:01 +0000
Message-ID: <465497.c3592378290@nixpkgs.nixlore.dev>
In-Reply-To: <465497@nixpkgs.nixlore.dev>
References: <465497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465497#issuecomment-3592378290
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for unstable versions that specifies the Git revision directly but still want `git describe` to describe the last tag, we could introduce a new attribute `extraTags` or make `fetchTags` to optionally take a list. (The latter requires `__structuredAttrs = true` that PR #464475 introduces.)

What do you think should extra-tag-fetching interface look like/be named as?

Update:
The implementation of such feature turns out to be complex. Let's defer it to subsequent PRs (e.g., #466743)
