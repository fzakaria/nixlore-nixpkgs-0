From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.30.4 -> 0.30.5
Date: Fri, 05 Jun 2026 11:05:03 +0000
Message-ID: <528150.rc3362212777@nixpkgs.nixlore.dev>
In-Reply-To: <528150.patch.bba51cb2479b@nixpkgs.nixlore.dev>
References: <528150@nixpkgs.nixlore.dev> <528150.patch.bba51cb2479b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528150#discussion_r3362212777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -110,13 +110,13 @@ let
>  
>    # Since v0.30, llama.cpp is consumed via CMake FetchContent rather than
>    # vendored in-tree. Pre-stage the pinned commit (read from upstream's
> -  # `LLAMA_CPP_VERSION` file — currently `b9493`) so the FetchContent step
> +  # `LLAMA_CPP_VERSION` file — currently `b9509`) so the FetchContent step

We should not repeat the version in this comment and have to update that, too, on every update.
