From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homarr: init at 1.31.0
Date: Sat, 02 Aug 2025 05:40:05 +0000
Message-ID: <430235.rc2249131851@nixpkgs.nixlore.dev>
In-Reply-To: <430235.patch.714bda6a2b37@nixpkgs.nixlore.dev>
References: <430235@nixpkgs.nixlore.dev> <430235.patch.714bda6a2b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430235#discussion_r2249131851
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homarr/package.nix b/pkgs/by-name/ho/homarr/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +      --set "NO_LOGFILES" "true" \
> +      --set "TSX_TSCONFIG_PATH" "$out/lib/homarr/tsconfig.json" \
> +      --append-flags "$out/lib/homarr/node_modules/tsx/dist/cli.mjs" \
> +      --append-flags "$out/lib/homarr/lib/index.ts"
> +  '';
> +
> +  meta = {
> +    description = "Modern and easy to use dashboard";

```suggestion
    description = "Modern and easy to use dashboard for your server";
```
following the main page contents
