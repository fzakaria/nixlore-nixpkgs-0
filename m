From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Sun, 08 Mar 2026 10:56:56 +0000
Message-ID: <497465.rc2901679117@nixpkgs.nixlore.dev>
In-Reply-To: <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r2901679117
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,195 @@
> [...]
> +
> +    cp -R ${finalAttrs.node_modules}/. .
> +
> +    chmod -R u+rwX node_modules
> +    patchShebangs node_modules
> +
> +    export PATH="$PWD/node_modules/.bin:$PATH"
> +    export npm_config_nodedir=${nodejs}

Both of theese vars are not needed
