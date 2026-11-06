From: "aidandenlinger" <aidandenlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] tealdeer: use system CA certificates
Date: Fri, 06 Nov 2026 18:17:55 +0000
Message-ID: <584108.c6692114256@nixpkgs.nixlore.dev>
In-Reply-To: <584108@nixpkgs.nixlore.dev>
References: <584108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584108#issuecomment-6692114256
X-GitHub-Login: aidandenlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- #576544

Labeling this backport as security since `release-26.05` has `tealdeer` version 1.8.1, which still has the compromised eMudhra certificates. (`tealdeer`'s bundled webpki roots [were updated in 1.9.1](https://github.com/tealdeer-rs/tealdeer/blob/main/CHANGELOG.md#v191-2026-10-24).) Merging this backport will have 1.8.1 use the system certificates. I'm the author of the PR, but not a maintainer of tealdeer so I can't merge-bot it in.
