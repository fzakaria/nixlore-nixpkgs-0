From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atmos: 1.194.1 -> 1.212.0
Date: Wed, 06 May 2026 22:16:19 +0000
Message-ID: <503719.rc3197844058@nixpkgs.nixlore.dev>
In-Reply-To: <503719.patch.0f0f4fa42cfd@nixpkgs.nixlore.dev>
References: <503719@nixpkgs.nixlore.dev> <503719.patch.0f0f4fa42cfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503719#discussion_r3197844058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atmos/package.nix b/pkgs/by-name/at/atmos/package.nix
> @@ -55,4 +57,11 @@ buildGoModule (finalAttrs: {
>      mainProgram = "atmos";
>      license = lib.licenses.asl20;
>    };
> +
> +  passthru.updateScript = nix-update-script {

passthru is to be pleased right above meta and meta should always be last.
