From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Mon, 15 Jun 2026 10:04:45 +0000
Message-ID: <531887.rc3412610375@nixpkgs.nixlore.dev>
In-Reply-To: <531887.patch.e84561a8ea9c@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.patch.e84561a8ea9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3412610375
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart/package.nix b/pkgs/by-name/st/stalwart/package.nix
> @@ -182,7 +188,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    passthru = {
>      inherit rocksdb; # make used rocksdb version available (e.g., for backup scripts)
> -    webadmin = buildPackages.callPackage ./webadmin.nix { };
> +    webui = buildPackages.callPackage ./webui.nix { };

This isn't new in this PR, but I'm wondering why `buildPackages` is used here?
