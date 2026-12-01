From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdb: rename from scowl, 2020.12.07 -> 2026.02.25
Date: Tue, 01 Dec 2026 13:07:39 +0000
Message-ID: <585467.rc4754547228@nixpkgs.nixlore.dev>
In-Reply-To: <585467.rc4718457287@nixpkgs.nixlore.dev>
References: <585467@nixpkgs.nixlore.dev> <585467.rc4718457287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585467#discussion_r4754547228
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esdb/package.nix b/pkgs/by-name/es/esdb/package.nix
> @@ -12,8 +12,10 @@
> [...]
>  
>  stdenv.mkDerivation (finalAttrs: {
> -  pname = "scowl";
> -  version = "2020.12.07";
> +  pname = "esdb";
> +  version = "2026.02.25";
> +  __structuredAttrs = true;
> +  strictDeps = true;

Do `__structuredAttrs` or `strictDeps` affect downstream users? I thought both of those only affect the current derivation.
