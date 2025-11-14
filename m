From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: Build with Python 3.12
Date: Fri, 14 Nov 2025 20:37:08 +0000
Message-ID: <455889.rc2528875680@nixpkgs.nixlore.dev>
In-Reply-To: <455889.rc2528680435@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev> <455889.rc2528680435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889#discussion_r2528875680
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/package.nix b/pkgs/by-name/ce/ceph/package.nix
> @@ -230,100 +241,6 @@ let
> [...]
> -        # * `bcrypt` > 4.0
> -        # * `cryptography` > 40
> -        # See:
> -        # * https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1899358602
> -        # * Upstream issue: https://tracker.ceph.com/issues/63529
> -        #   > Python Sub-Interpreter Model Used by ceph-mgr Incompatible With Python Modules Based on PyO3
> -        # * Moved to issue: https://tracker.ceph.com/issues/64213
> -        #   > MGR modules incompatible with later PyO3 versions - PyO3 modules may only be initialized once per interpreter process

I can reproduce the same failure.
