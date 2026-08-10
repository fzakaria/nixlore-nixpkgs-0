From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamos-devkit: 0.20240216.0 -> 0.20260803.0
Date: Mon, 10 Aug 2026 22:02:49 +0000
Message-ID: <551182.rc3753736825@nixpkgs.nixlore.dev>
In-Reply-To: <551182.patch.4643e0015898@nixpkgs.nixlore.dev>
References: <551182@nixpkgs.nixlore.dev> <551182.patch.4643e0015898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551182#discussion_r3753736825
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamos-devkit/package.nix b/pkgs/by-name/st/steamos-devkit/package.nix
> @@ -39,6 +41,33 @@ let
>      doCheck = false;
>      pythonImportsCheck = [ "imgui" ];
>    };
> +
> +  # see pyproject.toml in steamos-devkit
> +  xdialog = python3.pkgs.buildPythonPackage rec {
> +    pname = "xdialog";
> +    version = "c55ca29e69b124818a960d55e3ca0c7e559a8dda";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
