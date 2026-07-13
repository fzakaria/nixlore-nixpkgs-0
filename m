From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cleanit: fix build
Date: Mon, 13 Jul 2026 14:17:30 +0000
Message-ID: <541428.rc3571380182@nixpkgs.nixlore.dev>
In-Reply-To: <541428.rc3570979716@nixpkgs.nixlore.dev>
References: <541428@nixpkgs.nixlore.dev> <541428.rc3570979716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541428#discussion_r3571380182
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cleanit/default.nix b/pkgs/development/python-modules/cleanit/default.nix
> @@ -44,6 +44,7 @@ buildPythonPackage rec {
>    ];
>  
>    pythonRelaxDeps = [
> +    "chardet"
>      "click"
>      "jsonschema"

Done, thanks! Removed the obsolete `click` and `jsonschema` relaxations.
