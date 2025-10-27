From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: Build with Python 3.12
Date: Mon, 27 Oct 2025 11:39:42 +0000
Message-ID: <455889.rc2465336767@nixpkgs.nixlore.dev>
In-Reply-To: <455889.patch.e73414dce1b4@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev> <455889.patch.e73414dce1b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889#discussion_r2465336767
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/package.nix b/pkgs/by-name/ce/ceph/package.nix
> @@ -1,41 +1,29 @@
> [...]
>    nixosTests,
>  
>    # Runtime dependencies
> -
> -  # Remove once Ceph supports arrow-cpp >= 20, see:
> -  # * https://tracker.ceph.com/issues/71269
> -  # * https://github.com/NixOS/nixpkgs/issues/406306
> -  ceph-arrow-cpp ? callPackage ./arrow-cpp-19.nix { },

Is there a stable link we can provide here to check for current compatibility, similar to the comment we have for Python?
