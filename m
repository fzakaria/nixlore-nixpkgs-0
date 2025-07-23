From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-menu: migrate to by-name
Date: Wed, 23 Jul 2025 18:35:16 +0000
Message-ID: <427772.rc2226356004@nixpkgs.nixlore.dev>
In-Reply-To: <427772.patch.46fea020ad75@nixpkgs.nixlore.dev>
References: <427772@nixpkgs.nixlore.dev> <427772.patch.46fea020ad75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427772#discussion_r2226356004
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-menu/package.nix b/pkgs/by-name/bi/bitwarden-menu/package.nix
> @@ -19,12 +15,12 @@ buildPythonApplication rec {
>      hash = "sha256-vUlNqSVdGhfN5WjDjf1ub32Y2WoBndIdFzfCNwo5+Vg=";
>    };
>  
> -  nativeBuildInputs = [
> +  nativeBuildInputs = with python3Packages; [

`build-system`
