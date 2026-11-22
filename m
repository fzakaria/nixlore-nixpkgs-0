From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.9.4 -> 2.0.0
Date: Sun, 22 Nov 2026 19:40:53 +0000
Message-ID: <587355.rc4659669865@nixpkgs.nixlore.dev>
In-Reply-To: <587355.patch.0696230bee57@nixpkgs.nixlore.dev>
References: <587355@nixpkgs.nixlore.dev> <587355.patch.0696230bee57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587355#discussion_r4659669865
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-tuwunel/package.nix b/pkgs/by-name/ma/matrix-tuwunel/package.nix
> @@ -134,17 +134,33 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    };
>  
>    buildNoDefaultFeatures = true;
> -  # See https://github.com/matrix-construct/tuwunel/blob/main/src/main/Cargo.toml
> -  # for available features.
> +  # See [1] for the default features and [2]  for an explanation as to what they do.

```suggestion
  # See [1] for the default features and [2] for an explanation as to what they do.
```
