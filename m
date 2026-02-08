From: "Trivaris" <Trivaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sun, 08 Feb 2026 10:18:18 +0000
Message-ID: <487045.rc2779085577@nixpkgs.nixlore.dev>
In-Reply-To: <487045.rc2779083580@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.rc2779083580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2779085577
X-GitHub-Login: Trivaris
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

As I said in the commit message, the symlinking logic was moved to the millennium package itself, so adding the librariy to extraLibraries is enough
