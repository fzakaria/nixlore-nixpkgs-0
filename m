From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-xdist: use fetchFromGitHub
Date: Tue, 30 Sep 2025 22:31:35 +0000
Message-ID: <425674.rc2392971930@nixpkgs.nixlore.dev>
In-Reply-To: <425674.rc2392970405@nixpkgs.nixlore.dev>
References: <425674@nixpkgs.nixlore.dev> <425674.rc2392970405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425674#discussion_r2392971930
X-GitHub-Login: mdaniels5757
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

Apologies for not seeing this when I commented earlier!
