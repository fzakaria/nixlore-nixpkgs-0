From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{64, Wow}Packages.*: add aarch64 support
Date: Thu, 07 May 2026 09:45:40 +0000
Message-ID: <515625.rc3200455457@nixpkgs.nixlore.dev>
In-Reply-To: <515625.patch.194b54cf4c52@nixpkgs.nixlore.dev>
References: <515625@nixpkgs.nixlore.dev> <515625.patch.194b54cf4c52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515625#discussion_r3200455457
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
> @@ -268,6 +268,16 @@ stdenv.mkDerivation (
>            }
>          '';
>  
> +    # Fix dcomp test for aarch64

Has this been sent upstream?
