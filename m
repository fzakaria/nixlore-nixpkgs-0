From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.firedrake-fiat: 2025.4.0 -> 2025.4.1
Date: Thu, 04 Sep 2025 09:13:49 +0000
Message-ID: <439362.rc2321380239@nixpkgs.nixlore.dev>
In-Reply-To: <439362.rc2321015481@nixpkgs.nixlore.dev>
References: <439362@nixpkgs.nixlore.dev> <439362.rc2321015481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439362#discussion_r2321380239
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/firedrake-fiat/default.nix b/pkgs/development/python-modules/firedrake-fiat/default.nix
> @@ -14,15 +14,14 @@
> [...]
> -    repo = "fiat";
> -    tag = version;
> -    hash = "sha256-i+hDpeg4SYRF7OK6uh1p1gVscyuJ4FjmyUUiLR7P7/A=";
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "firedrake_fiat";
> +    hash = "sha256-63VLNSA5CirYJttl/hj+VnCSQdkwgFFGSOiTOYmc9Ac=";
>    };

tested with "nix-update python3Packages.firedrake-fiat --use-update-script" in firedrake-fiat~2
