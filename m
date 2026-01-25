From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rocmPackages: 7.0.2 -> 7.1.1
Date: Sun, 25 Jan 2026 00:03:57 +0000
Message-ID: <481349.rc2724718519@nixpkgs.nixlore.dev>
In-Reply-To: <481349.patch.6713c5e487e9@nixpkgs.nixlore.dev>
References: <481349@nixpkgs.nixlore.dev> <481349.patch.6713c5e487e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481349#discussion_r2724718519
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/rocm-runtime/default.nix b/pkgs/development/rocm-modules/rocm-runtime/default.nix
> @@ -53,21 +53,14 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    patches = [
> +    # Vendored upstream PR for fix for segfault when queue allocation fails
> +    # https://github.com/ROCm/rocm-systems/pull/2850
> +    ./queue-failure.patch

https://github.com/ROCm/rocm-systems/pull/2850
