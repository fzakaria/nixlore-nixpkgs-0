From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cloup: 3.1.0 -> 4.0.0
Date: Thu, 26 Nov 2026 00:58:53 +0000
Message-ID: <592082.rc4702696060@nixpkgs.nixlore.dev>
In-Reply-To: <592082.patch.ae599316ee48@nixpkgs.nixlore.dev>
References: <592082@nixpkgs.nixlore.dev> <592082.patch.ae599316ee48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592082#discussion_r4702696060
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cloup/default.nix b/pkgs/development/python-modules/cloup/default.nix
> @@ -2,31 +2,37 @@
> [...]
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "cloup";
> -  version = "3.1.0";
> +  version = "4.0.0";
>    pyproject = true;
>  
>    src = fetchPypi {

Mind switching to fetchFromGitHub, which is preferred over fetchPypi?
