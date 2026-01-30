From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openclaw: init at 2026.2.26
Date: Fri, 30 Jan 2026 20:14:04 +0000
Message-ID: <485407.rc2747844665@nixpkgs.nixlore.dev>
In-Reply-To: <485407.patch.adc9c1e8dcac@nixpkgs.nixlore.dev>
References: <485407@nixpkgs.nixlore.dev> <485407.patch.adc9c1e8dcac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485407#discussion_r2747844665
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +      --add-flags "$libdir/dist/index.js" \
> +      --set NODE_PATH "$libdir/node_modules"
> +    makeWrapper ${nodejs_22}/bin/node $out/bin/moltbot \
> +      --add-flags "$libdir/dist/index.js" \
> +      --set NODE_PATH "$libdir/node_modules"
> +    makeWrapper ${nodejs_22}/bin/node $out/bin/clawdbot \
> +      --add-flags "$libdir/dist/index.js" \
> +      --set NODE_PATH "$libdir/node_modules"

Use symlinks.
