From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.croniter: 6.0.0 -> 6.2.4
Date: Sun, 07 Jun 2026 19:36:18 +0000
Message-ID: <529086.rc3369959366@nixpkgs.nixlore.dev>
In-Reply-To: <529086.patch.0595fb2f6b21@nixpkgs.nixlore.dev>
References: <529086@nixpkgs.nixlore.dev> <529086.patch.0595fb2f6b21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529086#discussion_r3369959366
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/croniter/default.nix b/pkgs/development/python-modules/croniter/default.nix
> @@ -2,42 +2,56 @@
> [...]
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "croniter";
> -  version = "6.0.0";
> +  version = "6.2.2";
>    pyproject = true;
>  
>    src = fetchPypi {

Even though the decision is made prior to this PR, could we fetch from GitHub instead of PyPI? GitHub is a lot more transparent than PyPI.
