From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ament-cmake: init at 2.9.0, python3Packages.ament-index-python: init at 1.14.0, ament-lint: init at 0.21.0
Date: Fri, 20 Nov 2026 16:42:46 +0000
Message-ID: <517456.rc4645104374@nixpkgs.nixlore.dev>
In-Reply-To: <517456.patch.111132a3f67c@nixpkgs.nixlore.dev>
References: <517456@nixpkgs.nixlore.dev> <517456.patch.111132a3f67c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517456#discussion_r4645104374
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xacro/package.nix b/pkgs/by-name/xa/xacro/package.nix
> @@ -3,12 +3,29 @@
> [...]
> +  cmake,
>  }:
>  
>  python3Packages.buildPythonApplication (finalAttrs: {
>    pname = "xacro";
>    version = "2.1.1";
> -  pyproject = true;
> +  pyproject = false; # build with CMake to get tests

I know this was done earlier, but actually IIRC `pyproject = true` does a lot, and I can't actually remember all that it does. Is there no lever you can use that's less invasive?
