From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: add missing deps to buildInputs
Date: Wed, 25 Feb 2026 16:06:35 +0000
Message-ID: <493604.rc2853947266@nixpkgs.nixlore.dev>
In-Reply-To: <493604.rc2853018391@nixpkgs.nixlore.dev>
References: <493604@nixpkgs.nixlore.dev> <493604.rc2853018391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493604#discussion_r2853947266
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
> @@ -153,6 +153,8 @@ python3Packages.buildPythonApplication rec {
>    buildInputs = [
>      qt6.qtbase
>      qt6.qtsvg
> +    qt6.qtwebchannel

that is strange indeed. i can reliably re-build it though

egor, i applied the change and tested it
