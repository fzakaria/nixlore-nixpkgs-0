From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker: Revert nvidia container runtime to fix broken `--gpus all` support on NixOS 25.11
Date: Fri, 30 Jan 2026 09:03:17 +0000
Message-ID: <485166.rc2745294036@nixpkgs.nixlore.dev>
In-Reply-To: <485166.patch.811e53781892@nixpkgs.nixlore.dev>
References: <485166@nixpkgs.nixlore.dev> <485166.patch.811e53781892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485166#discussion_r2745294036
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
> @@ -13,13 +13,13 @@ let
>  in
>  buildGoModule (finalAttrs: {
>    pname = "nvidia-container-toolkit";
> -  version = "1.18.1";
> +  version = "1.17.9";

I think it would be worthwhile adding a comment to explain this is intentionally an old version, so someone doesn't come along and bump it
