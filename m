From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sby: 0.68 -> 0.69
Date: Thu, 10 Sep 2026 19:22:33 +0000
Message-ID: <561980.rc3982688916@nixpkgs.nixlore.dev>
In-Reply-To: <561980.patch.c9a8a3b3ad35@nixpkgs.nixlore.dev>
References: <561980@nixpkgs.nixlore.dev> <561980.patch.c9a8a3b3ad35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561980#discussion_r3982688916
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
> @@ -122,7 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
>      zlib
>    ]
>    ++ lib.optionals enablePython [
> -    python3
> +    pythonEnv

the installed python scripts import click, so it needs to propogate through here
