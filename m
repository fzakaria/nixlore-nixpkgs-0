From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocksdb_10_10: init at 10.10.1
Date: Sun, 19 Jul 2026 16:48:01 +0000
Message-ID: <537105.rc3610956741@nixpkgs.nixlore.dev>
In-Reply-To: <537105.patch.3185495d0c01@nixpkgs.nixlore.dev>
References: <537105@nixpkgs.nixlore.dev> <537105.patch.3185495d0c01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537105#discussion_r3610956741
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6660,25 +6660,25 @@ with pkgs;
>  
>    reposilitePlugins = recurseIntoAttrs (callPackage ../by-name/re/reposilite/plugins.nix { });
>  
> -  rocksdb_9_10 = rocksdb.overrideAttrs rec {
> +  rocksdb_10_10 = rocksdb.overrideAttrs rec {

Can we move those to by-name, please?
