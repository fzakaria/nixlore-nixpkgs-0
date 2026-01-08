From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: add license to be in complaince
Date: Thu, 08 Jan 2026 13:23:27 +0000
Message-ID: <477742.rc2672346130@nixpkgs.nixlore.dev>
In-Reply-To: <477742.rc2671588083@nixpkgs.nixlore.dev>
References: <477742@nixpkgs.nixlore.dev> <477742.rc2671588083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477742#discussion_r2672346130
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/package.nix b/pkgs/by-name/ap/apple-sdk/package.nix
> @@ -107,6 +107,9 @@ stdenvNoCC.mkDerivation (
>      meta = {
>        description = "Frameworks and libraries required for building packages on Darwin";
>        homepage = "https://developer.apple.com";
> +      # NOTE: We only strip the SDK to only symbol lists & header files for interoperability all encumbered binary code is removed.
> +      # Please see ....

It's a TODO.
