From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages: update on 2026-05-24
Date: Sun, 24 May 2026 14:57:36 +0000
Message-ID: <523633.rc3294839051@nixpkgs.nixlore.dev>
In-Reply-To: <523633.rc3294837173@nixpkgs.nixlore.dev>
References: <523633@nixpkgs.nixlore.dev> <523633.rc3294837173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523633#discussion_r3294839051
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -25,7 +25,7 @@ final: prev: {
>        version = "0.8.0-2";
>        knownRockspec =
>          (fetchurl {
> -          url = "mirror://luarocks/alt-getopt-0.8.0-2.rockspec";
> +          url = "https://loadk.com/luarocks/alt-getopt-0.8.0-2.rockspec";

Didn't know if mirror changed or something. Want me to just revert?
