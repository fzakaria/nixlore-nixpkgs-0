From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3packages.braintree: 4.41.0 -> 4.43.0
Date: Thu, 21 May 2026 22:02:33 +0000
Message-ID: <520215.rc3284606642@nixpkgs.nixlore.dev>
In-Reply-To: <520215.patch.fab38f96a88a@nixpkgs.nixlore.dev>
References: <520215@nixpkgs.nixlore.dev> <520215.patch.fab38f96a88a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520215#discussion_r3284606642
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/braintree/default.nix b/pkgs/development/python-modules/braintree/default.nix
> @@ -7,18 +7,22 @@
> [...]
> -    rev = version;
> -    hash = "sha256-5rTYRzlx/XueL6vF0/kM73bgN/QjvM55ZSLIWNI8YiQ=";
> +    tag = finalAttrs.version;
> +    hash = "sha256-4qLi6MplXaIT8+Us3Yb9fTph74XntagBNzyS//4K5Fk=";
>    };
>  
> +  strictDeps = true;
> +

```suggestion
```

`strictDeps = true;` is the default for Python packages.
