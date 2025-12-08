From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] img2pdf: replace gitea src with github
Date: Mon, 08 Dec 2025 09:03:35 +0000
Message-ID: <468264.rc2597692152@nixpkgs.nixlore.dev>
In-Reply-To: <468264.patch.592e7c5b2254@nixpkgs.nixlore.dev>
References: <468264@nixpkgs.nixlore.dev> <468264.patch.592e7c5b2254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468264#discussion_r2597692152
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/img2pdf/default.nix b/pkgs/development/python-modules/img2pdf/default.nix
> @@ -95,7 +96,7 @@ buildPythonPackage rec {
>    pythonImportsCheck = [ "img2pdf" ];
>  
>    meta = {
> -    changelog = "https://gitlab.mister-muffin.de/josch/img2pdf/src/tag/${src.tag}/CHANGES.rst";
> +    changelog = "https://gitlab.mister-muffin.de/josch/img2pdf/src/tag/${version}/CHANGES.rst";

Why change this?
