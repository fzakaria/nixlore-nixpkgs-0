From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tabby-terminal: init at 1.0.238
Date: Fri, 13 Nov 2026 18:09:03 +0000
Message-ID: <544039.rc4566904906@nixpkgs.nixlore.dev>
In-Reply-To: <544039.patch.6745a8f4381a@nixpkgs.nixlore.dev>
References: <544039@nixpkgs.nixlore.dev> <544039.patch.6745a8f4381a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544039#discussion_r4566904906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,293 @@
> [...]
> +      $out/share/tabby/lib \
> +      $out/share/tabby/patches \
> +      $out/share/tabby/tsconfig*.json \
> +      $out/share/tabby/webpack.config*.mjs \
> +      $out/share/tabby/*.yml \
> +      $out/share/tabby/yarn.lock
> +
> +    rm -f $out/share/tabby/dist/*.map $out/share/tabby/builtin-plugins/*/dist/*.map

```suggestion
    rm $out/share/tabby/dist/*.map $out/share/tabby/builtin-plugins/*/dist/*.map
```
