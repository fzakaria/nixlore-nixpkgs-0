From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multivnc: fix build failure; fix semver
Date: Sat, 04 Apr 2026 00:36:01 +0000
Message-ID: <506445.rc3034837994@nixpkgs.nixlore.dev>
In-Reply-To: <506445.patch.037e09f87137@nixpkgs.nixlore.dev>
References: <506445@nixpkgs.nixlore.dev> <506445.patch.037e09f87137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506445#discussion_r3034837994
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multivnc/package.nix b/pkgs/by-name/mu/multivnc/package.nix
> @@ -34,13 +34,12 @@ let
> [...]
> -    patches = [ ];
>    };
>  
>  in
>  stdenv.mkDerivation {
>    pname = "MultiVNC";
> -  version = "2.8.1";
> +  version = "0.6.0";

https://github.com/bk138/multivnc/releases/tag/MultiVNC-0.6.0 seems to be on commit `db927bbab2df771f1b5bea35b3eb425229cfb913` 👀
