From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Tue, 23 Sep 2025 13:30:52 +0000
Message-ID: <441728.rc2372349674@nixpkgs.nixlore.dev>
In-Reply-To: <441728.rc2368582769@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev> <441728.rc2368582769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#discussion_r2372349674
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -78,13 +100,51 @@ buildPythonPackage rec {
>      "torch"
>    ];
>  
> +  # Provide C compiler at runtime for Triton JIT.
> +  propagatedBuildInputs = [
> +    stdenv.cc

Thanks for the clarification.
