From: "rake5k" <rake5k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxconsoletools: rename from linuxConsoleTools, enable strictDeps & structuredAttrs
Date: Mon, 20 Jul 2026 15:24:40 +0000
Message-ID: <496300.rc3615434484@nixpkgs.nixlore.dev>
In-Reply-To: <496300.rc3608875713@nixpkgs.nixlore.dev>
References: <496300@nixpkgs.nixlore.dev> <496300.rc3608875713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496300#discussion_r3615434484
X-GitHub-Login: rake5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linuxconsoletools/package.nix b/pkgs/by-name/li/linuxconsoletools/package.nix
> @@ -11,6 +11,9 @@ stdenv.mkDerivation (finalAttrs: {
>    pname = "linuxconsoletools";
>    version = "1.8.1";
>  
> +  strictDeps = true;
> +  __structuredAttrs = true;

When CI says that, then shall it be this way.
