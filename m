From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: added Maintainer, __structuredAttrs, strictDeps,functional jupyter-kernel
Date: Mon, 11 Aug 2025 13:00:05 +0000
Message-ID: <432632.rc2266672648@nixpkgs.nixlore.dev>
In-Reply-To: <432632@nixpkgs.nixlore.dev>
References: <432632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432632#discussion_r2266672648
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evcxr-jupyter/package.nix b/pkgs/by-name/ev/evcxr-jupyter/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    fi
> +
> +    echo "evcxr_jupyter binary found at $out/bin/evcxr_jupyter"
> +  '';
> +
> +  meta = {
> +    description = "Jupyter kernel for Rust";
> +    homepage = "https://github.com/evcxr/evcxr";

```suggestion
    homepage = "https://github.com/evcxr/evcxr";
    changelog = "https://github.com/evcxr/evcxr/blob/${finalAttrs.src.tag}/RELEASE_NOTES.md";
```

Add changelog
