From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptop: migrate to pyproject
Date: Sat, 01 Aug 2026 20:58:30 +0000
Message-ID: <522357.rc3696620906@nixpkgs.nixlore.dev>
In-Reply-To: <522357.patch.1037fd449447@nixpkgs.nixlore.dev>
References: <522357@nixpkgs.nixlore.dev> <522357.patch.1037fd449447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522357#discussion_r3696620906
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptop/package.nix b/pkgs/by-name/cr/cryptop/package.nix
> @@ -6,14 +6,16 @@
>  python3Packages.buildPythonApplication (finalAttrs: {
>    pname = "cryptop";
>    version = "0.2.0";
> -  format = "setuptools";
> +  pyproject = true;
>  
>    src = fetchPypi {


Please add a comment explaining why we can't use `fetchFromGitHub`.
