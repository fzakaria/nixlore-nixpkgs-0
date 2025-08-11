From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: Add IEEE longdouble format
Date: Mon, 11 Aug 2025 14:01:20 +0000
Message-ID: <432809.rc2266874257@nixpkgs.nixlore.dev>
In-Reply-To: <432809.patch.7425ef5eef9a@nixpkgs.nixlore.dev>
References: <432809@nixpkgs.nixlore.dev> <432809.patch.7425ef5eef9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432809#discussion_r2266874257
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -926,6 +926,32 @@ rec {
> [...]
> +    builtins.getAttr cpu.name {
> +      "aarch64" = "IEEE_QUAD_LE";
> +      "armv5tel" = "IEEE_DOUBLE_LE";
> +      "armv6l" = "IEEE_DOUBLE_LE";
> +      "armv7a" = "IEEE_DOUBLE_LE";
> +      "armv7l" = "IEEE_DOUBLE_LE";
> +      "i686" = "IEEE_EXTENDED_LE";
> +      "loongarch64" = "IEEE_DOUBLE_LE"; # not well documented; usually binary64

cc @Aleksanaa
