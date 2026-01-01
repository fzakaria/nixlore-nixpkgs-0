From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] instagram-cli: init at 1.4.0
Date: Thu, 01 Jan 2026 01:04:09 +0000
Message-ID: <475508.rc2656019084@nixpkgs.nixlore.dev>
In-Reply-To: <475508.patch.ff418b8d3ae5@nixpkgs.nixlore.dev>
References: <475508@nixpkgs.nixlore.dev> <475508.patch.ff418b8d3ae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475508#discussion_r2656019084
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/instagram-cli/package.nix b/pkgs/by-name/in/instagram-cli/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/bin"
> +    cp -a "./dist/." "$out/bin"
> +    cp -a "./node_modules" "$out"
> +    cat > $out/bin/instagram-cli <<EOF

use makeWrapper or shebang
