From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/69] treewide: move python packages I maintain to finalAttrs
Date: Tue, 06 Jan 2026 20:59:24 +0000
Message-ID: <476981.rc2666273880@nixpkgs.nixlore.dev>
In-Reply-To: <476981.patch.c22e6f80b9ad@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev> <476981.patch.c22e6f80b9ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981#discussion_r2666273880
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atopile-easyeda2kicad/default.nix b/pkgs/development/python-modules/atopile-easyeda2kicad/default.nix
> @@ -43,9 +43,9 @@ buildPythonPackage rec {
>    meta = {
>      description = "Convert any LCSC components (including EasyEDA) to KiCad library";
>      homepage = "https://github.com/atopile/easyeda2kicad.py";
> -    changelog = "https://github.com/atopile/easyeda2kicad.py/releases/tag/${src.tag}";
> +    changelog = "https://github.com/atopile/easyeda2kicad.py/releases/tag/${finalAttrs.src.tag}";

😁
