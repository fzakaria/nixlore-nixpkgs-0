From: "daniellaing" <daniellaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gocardless-pro: 3.3.0 -> 3.28.0
Date: Tue, 24 Nov 2026 16:38:55 +0000
Message-ID: <522096.r6043409182@nixpkgs.nixlore.dev>
In-Reply-To: <522096@nixpkgs.nixlore.dev>
References: <522096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522096#pullrequestreview-6043409182
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As of version 3.4.0 `six` is no longer a dependency and can be removed.

Otherwise looks good.

Checked
- [x] Upstream changes: only breaking change is in version 3.4.0 which dropped python 2 support (doesn't affect nixpkgs)
- [x] Diff is only version and hashes
- [x] Package builds successfully on x86_64 linux
- [x] `nixpkgs-review` shows no failures
