From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{64, Wow}Packages.*: add aarch64 support
Date: Thu, 07 May 2026 10:48:16 +0000
Message-ID: <515625.rc3200834179@nixpkgs.nixlore.dev>
In-Reply-To: <515625.rc3200455457@nixpkgs.nixlore.dev>
References: <515625@nixpkgs.nixlore.dev> <515625.rc3200455457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515625#discussion_r3200834179
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
> @@ -268,6 +268,16 @@ stdenv.mkDerivation (
>            }
>          '';
>  
> +    # Fix dcomp test for aarch64

Hi,

I will do it; I'm currently working on other PRs.
But I will take care of it.

Best Regards
