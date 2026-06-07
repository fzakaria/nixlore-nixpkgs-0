From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chai: drop
Date: Sun, 07 Jun 2026 16:19:23 +0000
Message-ID: <529152.rc3369684433@nixpkgs.nixlore.dev>
In-Reply-To: <529152.patch.7139ca02789f@nixpkgs.nixlore.dev>
References: <529152@nixpkgs.nixlore.dev> <529152.patch.7139ca02789f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529152#discussion_r3369684433
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chai/default.nix b/pkgs/development/python-modules/chai/default.nix
> @@ -2,18 +2,23 @@
> [...]
>    pname = "chai";
>    version = "1.1.2";
> -  format = "setuptools";
> +  pyproject = true;
> +
> +  __structuredAttrs = true;
>  
>    src = fetchPypi {

Although the design decision was not made here, is there any reason to use `fetchPypi` instead of `fetchFromGitHub`? The latter is much more transparent.
