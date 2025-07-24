From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: add tor.proxyHook
Date: Thu, 24 Jul 2025 16:07:29 +0000
Message-ID: <426763.rc2228950626@nixpkgs.nixlore.dev>
In-Reply-To: <426763.patch.a3947d986ff7@nixpkgs.nixlore.dev>
References: <426763@nixpkgs.nixlore.dev> <426763.patch.a3947d986ff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426763#discussion_r2228950626
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -126,6 +126,11 @@ init_remote(){
>          echo "$sparseCheckout" | git sparse-checkout set --stdin ${nonConeMode:+--no-cone}
>      fi
>      ( [ -n "$http_proxy" ] && clean_git config --global http.proxy "$http_proxy" ) || true
> +    local proxy_pairs i

My bash is still kind of terrible. @ConnorBaker could you give this a look-over? I _think_ it's all right.
