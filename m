From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] COSMIC Beta
Date: Sat, 20 Sep 2025 17:50:57 +0000
Message-ID: <440950.rc2365740103@nixpkgs.nixlore.dev>
In-Reply-To: <440950.patch.00a877b5bfbd@nixpkgs.nixlore.dev>
References: <440950@nixpkgs.nixlore.dev> <440950.patch.00a877b5bfbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440950#discussion_r2365740103
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-files/package.nix b/pkgs/by-name/co/cosmic-files/package.nix
> @@ -12,26 +12,22 @@
> [...]
> -    VERGEN_GIT_SHA = finalAttrs.src.tag;
> -  };
> +  cargoHash = "sha256-7RANj+aXdmBVO66QDgcNrrU4qEGK4Py4+ZctYWU1OO8=";
>  
>    nativeBuildInputs = [
>      just
>      libcosmicAppHook
> +    rustPlatform.bindgenHook

Is there a reason why `rustPlatform.bindgenHook` was added to the `nativeBuildInputs` of `cosmic-files`?
