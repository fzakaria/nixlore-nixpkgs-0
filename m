From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.psycopg2: 2.9.10 -> 2.9.11
Date: Mon, 20 Oct 2025 02:37:41 +0000
Message-ID: <453489.rc2443679632@nixpkgs.nixlore.dev>
In-Reply-To: <453489.rc2443639411@nixpkgs.nixlore.dev>
References: <453489@nixpkgs.nixlore.dev> <453489.rc2443639411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453489#discussion_r2443679632
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg2/default.nix b/pkgs/development/python-modules/psycopg2/default.nix
> @@ -44,6 +44,7 @@ buildPythonPackage rec {
>    nativeBuildInputs = [
>      sphinxHook
>      sphinx-better-theme
> +    setuptools

seem like I can't forced push the branch on this pr as it is merged. should I open a new pr to fix it?
