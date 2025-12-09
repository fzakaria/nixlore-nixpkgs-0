From: "mitya57" <mitya57@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiosql: 13.4 -> 14.1
Date: Tue, 09 Dec 2025 19:06:54 +0000
Message-ID: <469261.rc2603990125@nixpkgs.nixlore.dev>
In-Reply-To: <469261.rc2603481216@nixpkgs.nixlore.dev>
References: <469261@nixpkgs.nixlore.dev> <469261.rc2603481216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469261#discussion_r2603990125
X-GitHub-Login: mitya57
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosql/default.nix b/pkgs/development/python-modules/aiosql/default.nix
> @@ -14,21 +16,21 @@
> [...]
>  buildPythonPackage rec {
>    pname = "aiosql";
> -  version = "13.4";
> +  version = "14.1";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.8";
> +  disabled = pythonOlder "3.10";

Updated!
