From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nix-secrets: init at 0.6.2
Date: Sat, 21 Nov 2026 18:09:13 +0000
Message-ID: <591061.rc4654226239@nixpkgs.nixlore.dev>
In-Reply-To: <591061.rc4654080094@nixpkgs.nixlore.dev>
References: <591061@nixpkgs.nixlore.dev> <591061.rc4654080094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591061#discussion_r4654226239
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-secrets/package.nix b/pkgs/by-name/ni/nix-secrets/package.nix
> @@ -0,0 +1,55 @@
> +{
> +  lib,
> +  makeBinaryWrapper,
> +  symlinkJoin,
> +  callPackage,
> +  unwrapped ? callPackage ./unwrapped.nix { },

Sure
