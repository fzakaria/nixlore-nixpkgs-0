From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Mon, 15 Sep 2025 10:46:47 +0000
Message-ID: <441728.rc2348593761@nixpkgs.nixlore.dev>
In-Reply-To: <441728.patch.88ff1cfbec14@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev> <441728.patch.88ff1cfbec14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#discussion_r2348593761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -27,18 +27,40 @@
> [...]
> +
>  buildPythonPackage rec {
>    pname = "unsloth";
> -  version = "2025.8.9";
> +  version = "2025.9.4";
>    pyproject = true;
>  
>    # Tags on the GitHub repo don't match

Do we really need to fetch twice? Maybe we use the pinned commit instead?
