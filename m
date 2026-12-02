From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plamo-translate: init at 1.2.1
Date: Wed, 02 Dec 2026 21:10:23 +0000
Message-ID: <592373.rc4776098628@nixpkgs.nixlore.dev>
In-Reply-To: <592373.patch.1ac244235074@nixpkgs.nixlore.dev>
References: <592373@nixpkgs.nixlore.dev> <592373.patch.1ac244235074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592373#discussion_r4776098628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plamo-translate/package.nix b/pkgs/by-name/pl/plamo-translate/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    [
> +      httpx
> +      huggingface-hub
> +      mcp
> +      transformers
> +    ]
> +    ++ mcp.optional-dependencies.cli
> +    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [

```suggestion
    ++ lib.optionals stdenv.hostPlatform.isDarwin [
```
Intel Mac is no more
