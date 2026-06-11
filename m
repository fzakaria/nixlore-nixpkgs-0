From: "b5e596" <b5e596@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prettier-java: init at 2.9.2
Date: Thu, 11 Jun 2026 17:37:14 +0000
Message-ID: <522821.rc3397920953@nixpkgs.nixlore.dev>
In-Reply-To: <522821.patch.e1d5f76f905b@nixpkgs.nixlore.dev>
References: <522821@nixpkgs.nixlore.dev> <522821.patch.e1d5f76f905b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522821#discussion_r3397920953
X-GitHub-Login: b5e596
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier-java/package.nix b/pkgs/by-name/pr/prettier-java/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +      --set NODE_PATH "$out/lib/node_modules" \
> +      --add-flags "--plugin" \
> +      --add-flags "$out/dist/index.cjs"
> +  '';
> +
> +  meta = {
> +    description = "Prettier with prettier-java preloaded";
> +    license = lib.licensesSpdx."Apache-2.0";

```suggestion
    license = lib.licenses.asl20;
```

Apparently using spdx is [frowned upon](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/meta.chapter.md#license-var-meta-license).
