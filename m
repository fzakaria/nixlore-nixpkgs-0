From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fints: 4.2.4 -> 5.0.0
Date: Sun, 18 Jan 2026 14:00:14 +0000
Message-ID: <478074.rc2702435057@nixpkgs.nixlore.dev>
In-Reply-To: <478074.rc2672559440@nixpkgs.nixlore.dev>
References: <478074@nixpkgs.nixlore.dev> <478074.rc2672559440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478074#discussion_r2702435057
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fints/default.nix b/pkgs/development/python-modules/fints/default.nix
> @@ -13,17 +14,15 @@
> [...]
>  
>  buildPythonPackage rec {
> -  version = "4.2.4";
> +  version = "5.0.0";
>    pname = "fints";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

The line was removed by https://github.com/NixOS/nixpkgs/pull/479090.
