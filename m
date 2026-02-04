From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 3.1.9 -> 3.3.0
Date: Wed, 04 Feb 2026 17:48:06 +0000
Message-ID: <486890.rc2765231267@nixpkgs.nixlore.dev>
In-Reply-To: <486890.rc2765203242@nixpkgs.nixlore.dev>
References: <486890@nixpkgs.nixlore.dev> <486890.rc2765203242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486890#discussion_r2765231267
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
> @@ -13,7 +13,7 @@
>  
>  buildGoModule rec {
>    pname = "argocd";
> -  version = "3.1.9";
> +  version = "3.3.0";

when changing, the repo hash to `lib.fakeHash` I see the new hash is: `sha256-FvN4JCG/5SxpnmdEH9X1sMX5dNlp/x0ALNysv+LWroU=` vs the old one being `sha256-l8MlEVfw8BoHS/ZCtxzi7M0xMMOvotXYnconB+3x/1k=`.

I'd recommend you setting the hashes to a fakeHash at first so you can get the new hashes, currently the package might built due to something being cached somewhere
