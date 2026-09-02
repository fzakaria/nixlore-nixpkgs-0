From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: 0.20.4 -> 0.22.2
Date: Wed, 02 Sep 2026 19:54:49 +0000
Message-ID: <559245.rc3918072274@nixpkgs.nixlore.dev>
In-Reply-To: <559245.patch.85d36d5a63f4@nixpkgs.nixlore.dev>
References: <559245@nixpkgs.nixlore.dev> <559245.patch.85d36d5a63f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559245#discussion_r3918072274
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blueprint-compiler/package.nix b/pkgs/by-name/bl/blueprint-compiler/package.nix
> @@ -16,20 +16,27 @@
>  }:
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "blueprint-compiler";
> -  version = "0.20.4";
> +  version = "0.22.2";

This version bump is part of GNOME 51. We should probably test it together with the rest of the GNOME updates. The same was done for GNOME 50, see https://github.com/NixOS/nixpkgs/pull/501286.
