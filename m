From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: add missing deps to buildInputs
Date: Wed, 25 Feb 2026 15:33:31 +0000
Message-ID: <493604.rc2853762409@nixpkgs.nixlore.dev>
In-Reply-To: <493604.rc2853018391@nixpkgs.nixlore.dev>
References: <493604@nixpkgs.nixlore.dev> <493604.rc2853018391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493604#discussion_r2853762409
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
> @@ -153,6 +153,8 @@ python3Packages.buildPythonApplication rec {
>    buildInputs = [
>      qt6.qtbase
>      qt6.qtsvg
> +    qt6.qtwebchannel

Building this PR, I still indeed get the same build error in https://github.com/NixOS/nixpkgs/issues/493728 on my machine.

I assume either the `nixpkgs-review` results above are doing a build, but not check, or there's some environmental impurity that causes it to fail.
