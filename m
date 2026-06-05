From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.30.4 -> 0.30.5
Date: Fri, 05 Jun 2026 11:05:15 +0000
Message-ID: <528150.rc3362213830@nixpkgs.nixlore.dev>
In-Reply-To: <528150.patch.bba51cb2479b@nixpkgs.nixlore.dev>
References: <528150@nixpkgs.nixlore.dev> <528150.patch.bba51cb2479b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528150#discussion_r3362213830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -110,13 +110,13 @@ let
> [...]
> +  # `LLAMA_CPP_VERSION` file — currently `b9509`) so the FetchContent step
>    # uses our copy instead of trying to clone over the network in the sandbox.
>    llamaCppSrc = fetchFromGitHub {
>      owner = "ggml-org";
>      repo = "llama.cpp";
> -    rev = "a731805cedc83c0514cbd808a2e38ec46c759cc2"; # tag b9493
> -    hash = "sha256-DO9J1mx9Jlp6qtCiJp2ZEi6R7H2YX1/sD7DGgBCtt0U=";
> +    rev = "6f3a9f3dee3c27545371044a3a38005721ac8a8e"; # tag b9509

Why are we not using tag if there is a tag?
