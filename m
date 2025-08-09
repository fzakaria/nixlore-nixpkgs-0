From: "y3owk1n" <y3owk1n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvs: init at 1.10.6
Date: Sat, 09 Aug 2025 18:48:32 +0000
Message-ID: <432062.rc2264919286@nixpkgs.nixlore.dev>
In-Reply-To: <432062.rc2264177957@nixpkgs.nixlore.dev>
References: <432062@nixpkgs.nixlore.dev> <432062.rc2264177957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432062#discussion_r2264919286
X-GitHub-Login: y3owk1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvs/package.nix b/pkgs/by-name/nv/nvs/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "nvs";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-Qp5c2F383Z0MxTtDt3wmLgxiAwfIJWupVDCePrBxNQI=";
> +  };
> +
> +  vendorHash = "sha256-l2FdnXA+vKVRekcIKt1R+MxppraTsmo0b/B7RNqnxjA=";
> +
> +  # Completions

Hi here ~ maintainer of this cli here. `-s` is to omit the symbol table on build, where `-w` omit some debugging information. Basically with `-s -w`, the built binary can be slightly smaller and faster. It won't fail the build with or without the `-s -w` flag as far as i know.
