From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acl: 2.3.2 -> 2.4.0
Date: Sun, 05 Jul 2026 09:08:29 +0000
Message-ID: <536757.rc3524603327@nixpkgs.nixlore.dev>
In-Reply-To: <536757.rc3524583984@nixpkgs.nixlore.dev>
References: <536757@nixpkgs.nixlore.dev> <536757.rc3524583984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536757#discussion_r3524603327
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/acl/default.nix b/pkgs/development/libraries/acl/default.nix
> @@ -13,11 +13,11 @@
> [...]
>    pname = "acl";
> -  version = "2.3.2";
> +  version = "2.4.0";
>  
>    src = fetchurl {
>      url = "mirror://savannah/acl/acl-${finalAttrs.version}.tar.gz";
> -    hash = "sha256-XyvbrWKXB6p9hcYj+ZSqih0t7FWnPeUgW6wL9gWKL3w=";
> +    hash = "sha256-c8hTw9ROH2k+WpaphvG9GdPQ2sLH1FPnlhd3dLxOX2o=";

huh. that's interesting. When I directly use `https://download.savannah.gnu.org/releases/acl/acl-2.4.0.tar.gz` as URL (the first one in `mirrors.nix`) I get `sha256-c8hTw9ROH2k+WpaphvG9GdPQ2sLH1FPnlhd3dLxOX2o=`. The same also for me with `mirror://savannah` on current `master`.
Could you find out which mirror you're using?
