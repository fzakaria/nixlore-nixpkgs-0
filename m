From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acl: 2.3.2 -> 2.4.0
Date: Sun, 05 Jul 2026 12:31:22 +0000
Message-ID: <536757.rc3524897740@nixpkgs.nixlore.dev>
In-Reply-To: <536757.rc3524583984@nixpkgs.nixlore.dev>
References: <536757@nixpkgs.nixlore.dev> <536757.rc3524583984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536757#discussion_r3524897740
X-GitHub-Login: whispersofthedawn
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

i got the same as leona, and a `nix-build -A acl.src --check` passes fine. if it helps, here's the tarball (`acl.src`) out of my nix store: 
[6bjcfvwxqd5zh78ljkjld8mxkdkr1jy8-acl-2.4.0.tar.gz](https://github.com/user-attachments/files/29673820/6bjcfvwxqd5zh78ljkjld8mxkdkr1jy8-acl-2.4.0.tar.gz)
