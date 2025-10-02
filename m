From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-xdist: use fetchFromGitHub
Date: Thu, 02 Oct 2025 10:59:58 +0000
Message-ID: <425674.rc2398329526@nixpkgs.nixlore.dev>
In-Reply-To: <425674.rc2392970405@nixpkgs.nixlore.dev>
References: <425674@nixpkgs.nixlore.dev> <425674.rc2392970405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425674#discussion_r2398329526
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-xdist/default.nix b/pkgs/development/python-modules/pytest-xdist/default.nix
> @@ -66,11 +64,11 @@ buildPythonPackage rec {
> [...]
>    setupHook = ./setup-hook.sh;
>  
> -  meta = with lib; {
> -    changelog = "https://github.com/pytest-dev/pytest-xdist/blob/v${version}/CHANGELOG.rst";
> -    description = "Pytest xdist plugin for distributed testing and loop-on-failing modes";
> +  meta = {
> +    changelog = "https://github.com/pytest-dev/pytest-xdist/blob/${src.tag}/CHANGELOG.rst";
> +    description = "Pytest plugin for distributed testing, most importantly across multiple CPUs";

I took it from upstream but I'll remove the part after the comma.
