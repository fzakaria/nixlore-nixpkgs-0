From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luaPackages: update on 2026-06-04
Date: Thu, 04 Jun 2026 16:08:49 +0000
Message-ID: <528000.rc3357364051@nixpkgs.nixlore.dev>
In-Reply-To: <528000.rc3357138431@nixpkgs.nixlore.dev>
References: <528000@nixpkgs.nixlore.dev> <528000.rc3357138431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528000#discussion_r3357364051
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -6381,7 +6381,7 @@ final: prev: {
>  
>        meta = {
>          homepage = "https://vicious.rtfd.io";
> -        license = lib.licenses.gpl2Plus;
> +        license.fullName = "GPL-2.0+";

Looks like viscious had just a wrong version number and the updater didn't know how to normalize the string we got from upstream. Fixed updater.
