From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.zodb: 6.1 -> 6.2 (python 3.14)
Date: Sat, 31 Jan 2026 16:06:46 +0000
Message-ID: <483794.rc2749703853@nixpkgs.nixlore.dev>
In-Reply-To: <483794.rc2749518931@nixpkgs.nixlore.dev>
References: <483794@nixpkgs.nixlore.dev> <483794.rc2749518931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483794#discussion_r2749703853
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zodb/default.nix b/pkgs/development/python-modules/zodb/default.nix
> @@ -3,49 +3,60 @@
>    fetchFromGitHub,
>    buildPythonPackage,
>    python,
> +  pythonAtLeast,
> +
> +  # build system

Done. I blame the AI that's been stuck into the editor.

I originally learned the same style from natsukium.
