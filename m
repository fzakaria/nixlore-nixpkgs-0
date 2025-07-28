From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.vllm: 0.9.1 -> 0.10.1.1
Date: Mon, 28 Jul 2025 23:42:47 +0000
Message-ID: <429117.rc2238035364@nixpkgs.nixlore.dev>
In-Reply-To: <429117.rc2238022128@nixpkgs.nixlore.dev>
References: <429117@nixpkgs.nixlore.dev> <429117.rc2238022128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429117#discussion_r2238035364
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -97,8 +98,8 @@ let
>    cutlass = fetchFromGitHub {
>      owner = "NVIDIA";
>      repo = "cutlass";
> -    tag = "v3.9.2";
> -    hash = "sha256-teziPNA9csYvhkG5t2ht8W8x5+1YGGbHm8VKx4JoxgI=";
> +    tag = "v4.0.0";
> +    hash = "";

Oops. They are only used when building with CUDA support. Fixed.
