From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certbot-full: set pname and version
Date: Mon, 26 Jan 2026 18:15:17 +0000
Message-ID: <483925.rc2728717281@nixpkgs.nixlore.dev>
In-Reply-To: <483925.rc2728286128@nixpkgs.nixlore.dev>
References: <483925@nixpkgs.nixlore.dev> <483925.rc2728286128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483925#discussion_r2728717281
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certbot/default.nix b/pkgs/development/python-modules/certbot/default.nix
> @@ -87,11 +87,15 @@ buildPythonPackage rec {
> [...]
>        pythonEnv = python.withPackages f;
>      in
> -    runCommand "certbot-with-plugins" { } ''
> -      mkdir -p $out/bin
> -      cd $out/bin
> -      ln -s ${pythonEnv}/bin/certbot
> -    '';
> +    runCommand "certbot-with-plugins"

Sure why not
