From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.yalms: init at 0.0.2
Date: Wed, 22 Apr 2026 18:44:23 +0000
Message-ID: <512253.rc3126191556@nixpkgs.nixlore.dev>
In-Reply-To: <512253.patch.90570dade99f@nixpkgs.nixlore.dev>
References: <512253@nixpkgs.nixlore.dev> <512253.patch.90570dade99f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512253#discussion_r3126191556
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -6304,6 +6304,38 @@ final: prev: {
>      }
>    ) { };
>  
> +  yalms =

Seems like you forgot a `callPackage` here
