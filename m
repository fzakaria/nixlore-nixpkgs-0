From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: add C-SKY (csky) cross-compilation support
Date: Wed, 15 Apr 2026 15:53:33 +0000
Message-ID: <510104.rc3087729843@nixpkgs.nixlore.dev>
In-Reply-To: <510104.patch.678b35583df6@nixpkgs.nixlore.dev>
References: <510104@nixpkgs.nixlore.dev> <510104.patch.678b35583df6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510104#discussion_r3087729843
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -1000,6 +1009,7 @@ rec {
>                gnuabi64 = abis.muslabi64;
>                gnuabielfv2 = abis.musl;
>                gnuabielfv1 = abis.musl;
> +              gnuabiv2 = abis.musl;

This is different from gnuabielfv2?
