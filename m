From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] COSMIC Beta
Date: Sat, 20 Sep 2025 17:57:09 +0000
Message-ID: <440950.rc2365742072@nixpkgs.nixlore.dev>
In-Reply-To: <440950.rc2365740103@nixpkgs.nixlore.dev>
References: <440950@nixpkgs.nixlore.dev> <440950.rc2365740103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440950#discussion_r2365742072
X-GitHub-Login: HeitorAugustoLN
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

Yes, `cosmic-files` now has the `bindgen` dependency.

https://github.com/pop-os/cosmic-files/commit/3beda45a6f81d96cbc054f45c2b168b1f9e111b9
