From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxconsoletools: rename from linuxConsoleTools, enable strictDeps & structuredAttrs
Date: Mon, 20 Jul 2026 13:43:47 +0000
Message-ID: <496300.rc3614725172@nixpkgs.nixlore.dev>
In-Reply-To: <496300.rc3608875713@nixpkgs.nixlore.dev>
References: <496300@nixpkgs.nixlore.dev> <496300.rc3608875713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496300#discussion_r3614725172
X-GitHub-Login: quantenzitrone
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

I initially didn't want to change anything about the package other than renaming it, but CI considers a renamed package as a new package in `pkgs/by-name` and requires `strictDeps` and `__structuredAttrs` to be enabled.
So I'd say its directly related to the rename.
