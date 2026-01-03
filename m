From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3.pkgs.paddle{ocr,x}: various improvements
Date: Sat, 03 Jan 2026 08:27:28 +0000
Message-ID: <475820.rc2658800085@nixpkgs.nixlore.dev>
In-Reply-To: <475820.patch.887946d26cc0@nixpkgs.nixlore.dev>
References: <475820@nixpkgs.nixlore.dev> <475820.patch.887946d26cc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475820#discussion_r2658800085
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bce-python-sdk/default.nix b/pkgs/development/python-modules/bce-python-sdk/default.nix
> @@ -1,34 +1,39 @@
> [...]
>  
> -  disabled = pythonAtLeast "3.13";
> -
> -  src = fetchPypi {
> -    pname = "bce_python_sdk";
> -    inherit version;
> -    hash = "sha256-S/AbIubRcszZSqIB+LxvKpjQ2keEFg53z6z8xxwmhr4=";
> +  src = fetchFromGitHub {

The code on GitHub is an older version: 0.9.54
