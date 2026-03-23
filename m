From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pdbfixer: fix build
Date: Mon, 23 Mar 2026 19:53:04 +0000
Message-ID: <502410.rc2977246125@nixpkgs.nixlore.dev>
In-Reply-To: <502410.patch.875e84c10a34@nixpkgs.nixlore.dev>
References: <502410@nixpkgs.nixlore.dev> <502410.patch.875e84c10a34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502410#discussion_r2977246125
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdbfixer/default.nix b/pkgs/development/python-modules/pdbfixer/default.nix
> @@ -21,12 +22,13 @@ buildPythonPackage rec {
>      hash = "sha256-X2P5cWmdvAjY9dMFB+R21advkdYizR8PmevMPR0RR0o=";
>    };
>  
> -  nativeBuildInputs = [
> +  build-system = [
>      setuptools
>      wheel

I think `wheel` could be removed.
