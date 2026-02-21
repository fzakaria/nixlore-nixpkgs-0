From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kara: 0.8.0 -> 0.8.0-unstable-2026-02-20
Date: Sat, 21 Feb 2026 16:27:08 +0000
Message-ID: <492805.rc2836333991@nixpkgs.nixlore.dev>
In-Reply-To: <492805.rc2836286489@nixpkgs.nixlore.dev>
References: <492805@nixpkgs.nixlore.dev> <492805.rc2836286489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492805#discussion_r2836333991
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kara/package.nix b/pkgs/by-name/ka/kara/package.nix
> @@ -7,22 +7,41 @@
> [...]
> -    hash = "sha256-gdYwgHNnkvayd7GK9H8AZHeKL589hU6MN9DXiUkSU3A=";
> +    rev = "2c9f7926d2da41324e9f56355be314a5c76fe022";
> +    hash = "sha256-SqFEtz4X9ZbzA4hEgHLDIqhQE0kuB6ht5i1gyFeEHyM=";
>    };
>  
> -  installPhase = ''
> -    runHook preInstall
> +  nativeBuildInputs = with pkgs; [

Seems to build right for me on x86_64-linux and aarch64-linux, so I think you've got it. I can't test since I don't use Plasma or Kara, but the build process at least looks right.
