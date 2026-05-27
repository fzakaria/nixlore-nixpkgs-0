From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pretix: 2026.4.2 -> 2026.5.0
Date: Wed, 27 May 2026 22:59:07 +0000
Message-ID: <525036.rc3314302326@nixpkgs.nixlore.dev>
In-Reply-To: <525036.patch.97d599ca33e6@nixpkgs.nixlore.dev>
References: <525036@nixpkgs.nixlore.dev> <525036.patch.97d599ca33e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525036#discussion_r3314302326
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
> @@ -237,12 +188,53 @@ python.pkgs.buildPythonApplication rec {
> [...]
> -  optional-dependencies = with python.pkgs; {
> +  optional-dependencies = with pythonPackages; {
>      memcached = [
>        pylibmc
>      ];
>    };
>  
> +  pythonRelaxDeps = [

At this point we might as well relax everything as this list is probably close to everything.
