From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib, mkDerivation: Document overriding functions
Date: Fri, 22 Aug 2025 21:45:19 +0000
Message-ID: <428563.rc2294807551@nixpkgs.nixlore.dev>
In-Reply-To: <428563.patch.b3255718ac50@nixpkgs.nixlore.dev>
References: <428563@nixpkgs.nixlore.dev> <428563.patch.b3255718ac50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428563#discussion_r2294807551
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -84,6 +84,10 @@ let
>        args = rattrs (args // { inherit finalPackage overrideAttrs; });
>        #              ^^^^
>  
> +      /**
> +        Override the attributes that were passed to `mkDerivation` in order to generate this derivation.
> +      */
> +      # NOTE: the above documentation had to be duplicated in `lib/customisation.nix`: `makeOverridable`.

I was not able to get this to show up in `nix repl`. @roberth can you tell me where you saw this documentation be needed?
