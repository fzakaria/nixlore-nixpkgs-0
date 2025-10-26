From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build ceph with Python 3.12; move to pkgs/by-name
Date: Sun, 26 Oct 2025 14:25:11 +0000
Message-ID: <443671.rc2463850365@nixpkgs.nixlore.dev>
In-Reply-To: <443671.patch.3df23a82c966@nixpkgs.nixlore.dev>
References: <443671@nixpkgs.nixlore.dev> <443671.patch.3df23a82c966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443671#discussion_r2463850365
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -1,621 +0,0 @@
> [...]
> -        url = "https://github.com/ceph/ceph/commit/01306208eac492ee0e67bff143fc32d0551a2a6f.patch?full_index=1";
> -        hash = "sha256-OnDrr72inzGXXYxPFQevsRZImSvI0uuqFHqtFU2dPQE=";
> -      })
> -
> -      # See:
> -      # * <https://github.com/boostorg/python/issues/394>
> -      # * <https://aur.archlinux.org/cgit/aur.git/commit/?h=ceph&id=8c5cc7d8deec002f7596b6d0860859a0a718f12b>
> -      # * <https://github.com/ceph/ceph/pull/60999>

Comments like the above should not be removed.

Spotting such removals is another good point why refactorings to e.g. `by-name` should be split from feature updates.
