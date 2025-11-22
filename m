From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add vulkan acceleration option
Date: Sat, 22 Nov 2025 02:21:52 +0000
Message-ID: <463430.rc2551737116@nixpkgs.nixlore.dev>
In-Reply-To: <463430.patch.b0369b28e34e@nixpkgs.nixlore.dev>
References: <463430@nixpkgs.nixlore.dev> <463430.patch.b0369b28e34e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463430#discussion_r2551737116
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -268,10 +270,11 @@ goBuild (finalAttrs: {
>        inherit ollama;
>      }
>      // lib.optionalAttrs stdenv.hostPlatform.isLinux {
> -      inherit ollama-rocm ollama-cuda;
> +      inherit ollama-rocm ollama-cuda ollama-vulkan;

This should not be added before defined. You need 3 commits
