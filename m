From: "terrorbyte" <terrorbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks-server: init at 0.1.5
Date: Sat, 29 Nov 2025 23:26:33 +0000
Message-ID: <426432.rc2573247099@nixpkgs.nixlore.dev>
In-Reply-To: <426432.rc2312508773@nixpkgs.nixlore.dev>
References: <426432@nixpkgs.nixlore.dev> <426432.rc2312508773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426432#discussion_r2573247099
X-GitHub-Login: terrorbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foks-server/package.nix b/pkgs/by-name/fo/foks-server/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    cd -
> +    # Copy htmx dependency from node modules
> +    cd ./server/web/static
> +    mkdir -p ./js
> +    cp ${foksNodeModules}/node_modules/htmx.org/dist/htmx.js ./js/htmx.js
> +    cp ${foksNodeModules}/node_modules/htmx.org/dist/htmx.min.js ./js/htmx.min.js
> +    cd -
> +  '';

Good nits. Ty
