From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsysprof-capture: enable strictDeps, enable structuredAttrs
Date: Fri, 21 Aug 2026 21:28:47 +0000
Message-ID: <555089.r4997586325@nixpkgs.nixlore.dev>
In-Reply-To: <555089@nixpkgs.nixlore.dev>
References: <555089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555089#pullrequestreview-4997586325
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- After rebasing on the merge base between `master` and `staging` (2f3aa44ed8975f834c76d5ca91b11c42c3158097 at the time of writing):
  - Verified that `libsysprof-capture` builds on `x86_64-linux`
  - Verified build output equality minus store paths

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
