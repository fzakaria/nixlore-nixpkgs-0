From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gfsubsets: 2024.9.25 -> 2025.11.4
Date: Mon, 29 Dec 2025 16:47:00 +0000
Message-ID: <459246.rc2651363640@nixpkgs.nixlore.dev>
In-Reply-To: <459246.patch.cd1b8df07343@nixpkgs.nixlore.dev>
References: <459246@nixpkgs.nixlore.dev> <459246.patch.cd1b8df07343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459246#discussion_r2651363640
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gfsubsets/default.nix b/pkgs/development/python-modules/gfsubsets/default.nix
> @@ -36,10 +35,17 @@ buildPythonPackage rec {
>    doCheck = false;
>    pythonImportsCheck = [ "gfsubsets" ];
>  
> +  # days and months have leading zeros for GitHub releases, but not on PyPI

Why not use `fetchFromGitHub` and avoid the issue?
