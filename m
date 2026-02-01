From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unar: migrate package and top-level argument to by-name
Date: Sun, 01 Feb 2026 22:34:22 +0000
Message-ID: <486023.rc2752056551@nixpkgs.nixlore.dev>
In-Reply-To: <486023.patch.2f8d92273a06@nixpkgs.nixlore.dev>
References: <486023@nixpkgs.nixlore.dev> <486023.patch.2f8d92273a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486023#discussion_r2752056551
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unar/package.nix b/pkgs/by-name/un/unar/package.nix
> @@ -12,7 +12,7 @@
>    xcbuildHook,
>  }:
>  
> -stdenv.mkDerivation rec {

This PR title is misleading. This is more than a move to `by-name`. Why replacing `stdenv` with `clangStdenv`?
