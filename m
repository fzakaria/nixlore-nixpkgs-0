From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rare: move to by-name, modernize, adopt
Date: Sat, 11 Oct 2025 23:25:57 +0000
Message-ID: <451165.rc2423207341@nixpkgs.nixlore.dev>
In-Reply-To: <451165.patch.8174cdfdc130@nixpkgs.nixlore.dev>
References: <451165@nixpkgs.nixlore.dev> <451165.patch.8174cdfdc130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451165#discussion_r2423207341
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rare/package.nix b/pkgs/by-name/ra/rare/package.nix
> @@ -55,12 +50,12 @@ buildPythonApplication rec {
>    # Project has no tests
>    doCheck = false;
>  
> -  meta = with lib; {
> +  meta = {
>      description = "GUI for Legendary, an Epic Games Launcher open source alternative";
>      homepage = "https://github.com/RareDevs/Rare";
>      maintainers = [ ];

Would you be willing to maintain this?
