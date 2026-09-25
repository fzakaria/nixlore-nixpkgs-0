From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] grist-core: init at 1.7.19
Date: Fri, 25 Sep 2026 09:17:44 +0000
Message-ID: <566754.rc4103026148@nixpkgs.nixlore.dev>
In-Reply-To: <566754.rc4102868727@nixpkgs.nixlore.dev>
References: <566754@nixpkgs.nixlore.dev> <566754.rc4102868727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566754#discussion_r4103026148
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grist-core/fetch-grist-enterprise.nix b/pkgs/by-name/gr/grist-core/fetch-grist-enterprise.nix
> @@ -0,0 +1,54 @@
> [...]
> +{
> +  gristSrc,
> +  version,
> +  hash,
> +  offlineCacheHash,
> +}:
> +rec {
> +  src = stdenv.mkDerivation (finalAttrs: {

I can split the two packages if needed yes
