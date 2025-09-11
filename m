From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsertrix-crawler: init at 1.12.4
Date: Thu, 11 Sep 2025 04:58:40 +0000
Message-ID: <441904.rc2338567676@nixpkgs.nixlore.dev>
In-Reply-To: <441904.patch.d6fa94697cca@nixpkgs.nixlore.dev>
References: <441904@nixpkgs.nixlore.dev> <441904.patch.d6fa94697cca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441904#discussion_r2338567676
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/browsertrix-crawler/package.nix b/pkgs/by-name/br/browsertrix-crawler/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    ln -sfv ${nodejs}/include $HOME/.node-gyp/${nodejs.version}
> +    export npm_config_nodedir=${nodejs}
> +
> +    pkg-config --modversion vips-cpp
> +    (cd node_modules/sharp && yarn --offline run install)
> +  '';
> +
> +  installPhase = ''

add preInstall postInstall
