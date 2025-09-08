From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] anytype: add custom update script
Date: Mon, 08 Sep 2025 22:42:48 +0000
Message-ID: <441095.rc2331535371@nixpkgs.nixlore.dev>
In-Reply-To: <441095.patch.1de0558391e4@nixpkgs.nixlore.dev>
References: <441095@nixpkgs.nixlore.dev> <441095.patch.1de0558391e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441095#discussion_r2331535371
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
> @@ -12,27 +12,23 @@
>    commandLineArgs ? "",
>  }:
>  
> -let
> +buildNpmPackage (finalAttrs: {

@Adda0 This is where the let statement was removed. The structure is pretty much the same, so the diff isn't that obvious.
