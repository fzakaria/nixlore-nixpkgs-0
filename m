From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmlstarlet: 1.6.1 -> 1.7.0
Date: Fri, 18 Sep 2026 13:12:31 +0000
Message-ID: <564063.rc4047023709@nixpkgs.nixlore.dev>
In-Reply-To: <564063.patch.a940c632a579@nixpkgs.nixlore.dev>
References: <564063@nixpkgs.nixlore.dev> <564063.patch.a940c632a579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564063#discussion_r4047023709
X-GitHub-Login: pbsds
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

used by arch https://archlinux.org/packages/extra/x86_64/xmlstarlet/ :+1:
