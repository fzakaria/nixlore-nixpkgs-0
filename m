From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sun, 08 Feb 2026 10:21:27 +0000
Message-ID: <487045.rc2779092030@nixpkgs.nixlore.dev>
In-Reply-To: <487045.rc2779083580@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.rc2779083580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2779092030
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steam-millennium/package.nix b/pkgs/by-name/st/steam-millennium/package.nix
> @@ -9,34 +8,18 @@ let
> [...]
>    extraLibraries =
>      libPkgs:
>      let
>        prevLibs = if prev ? extraLibraries then prev.extraLibraries libPkgs else [ ];
>        millenniumLibs = millenniumLibraries libPkgs;
>      in
>      prevLibs ++ millenniumLibs;
> -  extraPkgs = extraPkgs: [

I see, though I think it might be better to put the symlink here, because the symlink isn't inherently part of the build of Millennium itself.
