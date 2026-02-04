From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 3.1.9 -> 3.3.0
Date: Wed, 04 Feb 2026 17:41:10 +0000
Message-ID: <486890.rc2765203242@nixpkgs.nixlore.dev>
In-Reply-To: <486890.patch.877b6a72534e@nixpkgs.nixlore.dev>
References: <486890@nixpkgs.nixlore.dev> <486890.patch.877b6a72534e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486890#discussion_r2765203242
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

this is not enough to have argocd updated, you would need to update the hash for the [repo](https://github.com/coillteoir/nixpkgs/blob/aa29bb78af6f8d25ab2145262f6e85b0dbe94f98/pkgs/by-name/ar/argocd/package.nix#L22)
There's a chance the offlineCache hash will also be different.
