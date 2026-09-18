From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmlstarlet: 1.6.1 -> 1.7.0
Date: Fri, 18 Sep 2026 14:35:21 +0000
Message-ID: <564063.rc4047687500@nixpkgs.nixlore.dev>
In-Reply-To: <564063.rc4047023709@nixpkgs.nixlore.dev>
References: <564063@nixpkgs.nixlore.dev> <564063.rc4047023709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564063#discussion_r4047687500
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmlstarlet/package.nix b/pkgs/by-name/xm/xmlstarlet/package.nix
> @@ -1,44 +1,34 @@
> [...]
> -    url = "mirror://sourceforge/xmlstar/xmlstarlet-${finalAttrs.version}.tar.gz";
> -    sha256 = "1jp737nvfcf6wyb54fla868yrr39kcbijijmjpyk4lrpyg23in0m";
> +  src = fetchFromGitHub {
> +    owner = "xmlstarlet";
> +    repo = "xmlstarlet";
> +    tag = "${finalAttrs.version}";
> +    hash = "sha256-dnuDDr14ACB16r1/N9g71RxPaVjHbikjDef3OLqzMZQ=";
>    };

The old website (https://xmlstar.sourceforge.net/) links the GitHub. And the GitHub links the new home page. Though doing —version in xml starlet stills shows the old homepage—so that’s probably a harmless bug lol
