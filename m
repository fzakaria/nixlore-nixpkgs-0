From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno{,-cli}: 4.3.0 -> 4.4.0
Date: Sun, 29 Nov 2026 19:12:07 +0000
Message-ID: <592660.rc4732762903@nixpkgs.nixlore.dev>
In-Reply-To: <592660.rc4731359443@nixpkgs.nixlore.dev>
References: <592660@nixpkgs.nixlore.dev> <592660.rc4731359443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592660#discussion_r4732762903
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno-cli/package.nix b/pkgs/by-name/br/bruno-cli/package.nix
> @@ -63,6 +63,7 @@ buildNpmPackage {
>      npm run build --workspace=packages/bruno-converters
>      npm run build --workspace=packages/bruno-query
>      npm run build --workspace=packages/bruno-filestore
> +    npm run build --workspace=packages/bruno-io

Added it to bruno too. i'd left it out because upstream doesn't use it as a dependency of the ui right now, but you're right, it's better to follow upstream
