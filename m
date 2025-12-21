From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoprism: fix model linking
Date: Sun, 21 Dec 2025 17:32:55 +0000
Message-ID: <472784.rc2637980868@nixpkgs.nixlore.dev>
In-Reply-To: <472784.rc2637809759@nixpkgs.nixlore.dev>
References: <472784@nixpkgs.nixlore.dev> <472784.rc2637809759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472784#discussion_r2637980868
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photoprism/package.nix b/pkgs/by-name/ph/photoprism/package.nix
> @@ -84,10 +84,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    mkdir -p ${assets_path}/models
> +    ln -s ${frontend}/assets/models/* ${assets_path}/models
> +
>      # install tensorflow models
> -    ln -s ${nasnet}/nasnet ${assets_path}
> -    ln -s ${nsfw}/nsfw ${assets_path}
> -    ln -s ${facenet}/facenet ${assets_path}
> +    ln -s ${nasnet}/nasnet ${assets_path}/models

Done!
