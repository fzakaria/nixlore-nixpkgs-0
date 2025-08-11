From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: added Maintainer, __structuredAttrs, strictDeps,functional jupyter-kernel
Date: Mon, 11 Aug 2025 11:53:58 +0000
Message-ID: <432632.rc2266477089@nixpkgs.nixlore.dev>
In-Reply-To: <432632@nixpkgs.nixlore.dev>
References: <432632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432632#discussion_r2266477089
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evcxr-jupyter/package.nix b/pkgs/by-name/ev/evcxr-jupyter/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +      exit 1
> +    fi
> +
> +    echo "evcxr_jupyter binary found at $out/bin/evcxr_jupyter"
> +  '';
> +
> +  meta = {
> +    description = "A Jupyter kernel for Rust";

```suggestion
    description = "Jupyter kernel for Rust";
```

From [Contributing to Nixpkgs packages](https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes):

> meta.description must:
    ...
    Not start with the definite or an indefinite article.
