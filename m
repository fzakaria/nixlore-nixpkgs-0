From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Thu, 01 Jan 2026 00:39:47 +0000
Message-ID: <475728.rc2656009884@nixpkgs.nixlore.dev>
In-Reply-To: <475728.patch.170a204e34cb@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.patch.170a204e34cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2656009884
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -0,0 +1,195 @@
> [...]
> +
> +    echo "Installing libptrscan..."
> +    mkdir -p libpince/libptrscan
> +    tar xf ${libptrscanSource} -C libpince/libptrscan
> +    tar xf ${libptrscanBinary} -C libpince/libptrscan --strip-components 1
> +
> +    echo "Compiling translations..."
> +    if [ -d "i18n/ts" ]; then

Why use if, and under what circumstances does the directory exist or not?
