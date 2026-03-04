From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Wed, 04 Mar 2026 16:08:13 +0000
Message-ID: <496253.rc2884678709@nixpkgs.nixlore.dev>
In-Reply-To: <496253.patch.1193a3579f9d@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev> <496253.patch.1193a3579f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#discussion_r2884678709
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -61,94 +66,26 @@ rustPlatform.buildRustPackage (
> [...]
> -      ./mdbook-0.5-support.patch
> -    ];
> -
> -    postPatch = ''
> -      # mdbook 0.5 uses asset hashing for CSS/JS files
> -      # Remove custom theme to use default mdbook theme with correct asset references
> -      rm -f book/theme/index.hbs
> +    name = "helix";

```suggestion
    pname = "helix";
```

Did you mean `pname`, right?
