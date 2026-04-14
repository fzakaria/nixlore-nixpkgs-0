From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fully vendored rocksdb
Date: Tue, 14 Apr 2026 13:24:52 +0000
Message-ID: <509666.rc3079759701@nixpkgs.nixlore.dev>
In-Reply-To: <509666.patch.1cf4c7c37644@nixpkgs.nixlore.dev>
References: <509666@nixpkgs.nixlore.dev> <509666.patch.1cf4c7c37644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509666#discussion_r3079759701
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/scope.nix b/pkgs/by-name/ce/ceph/scope.nix
> @@ -2,7 +2,7 @@
>  
>  # the README.md in the same directory contains further information on why this requires a scope
>  lib.makeScope pkgs.newScope (self: {
> -  ceph-rocksdb = self.callPackage ./rocksdb.nix { };
> +  ceph-rocksdb = self.callPackage ./rocksdb { };

Please also add a comment that explains why we vendor it and what decides when we could un-vendor it.
