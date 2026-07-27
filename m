From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] napi-rs-cli_3: init at 3.7.4
Date: Mon, 27 Jul 2026 20:33:50 +0000
Message-ID: <484061.rc3660704889@nixpkgs.nixlore.dev>
In-Reply-To: <484061.patch.0d430d1d1dbc@nixpkgs.nixlore.dev>
References: <484061@nixpkgs.nixlore.dev> <484061.patch.0d430d1d1dbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484061#discussion_r3660704889
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/napi-rs-cli_3/package.nix b/pkgs/by-name/na/napi-rs-cli_3/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +    makeWrapper ${lib.getExe nodejs} "$out/bin/napi" \
> +      --add-flags "$out/lib/napi-rs-cli/dist/cli.js" \
> +      --set NODE_PATH "$out/lib/napi-rs-cli/node_modules"
> +
> +    runHook postInstall
> +  '';
> +

```suggestion

  strictDeps = true;
  __structuredAttrs = true;

```
