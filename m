From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.manim: 0.19.2 -> 0.20.0
Date: Sat, 21 Feb 2026 21:53:17 +0000
Message-ID: <492719.rc2836707127@nixpkgs.nixlore.dev>
In-Reply-To: <492719.patch.287de4b09254@nixpkgs.nixlore.dev>
References: <492719@nixpkgs.nixlore.dev> <492719.patch.287de4b09254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492719#discussion_r2836707127
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manim/default.nix b/pkgs/development/python-modules/manim/default.nix
> @@ -205,6 +205,10 @@ buildPythonPackage rec {
>  
>    buildInputs = [ cairo ];
>  
> +  pythonRelaxDeps = [
> +    # "av"

remove ?
