From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] recurseIntoAttrsWith: init
Date: Wed, 28 Jan 2026 09:25:42 +0000
Message-ID: <482817.rc2735671861@nixpkgs.nixlore.dev>
In-Reply-To: <482817.patch.1a105443c932@nixpkgs.nixlore.dev>
References: <482817@nixpkgs.nixlore.dev> <482817.patch.1a105443c932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482817#discussion_r2735671861
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -369,6 +369,21 @@ let
> [...]
> +          "eval"
> +          "search"
> +        ]
> +      );
> +      default = "eval";
> +      description = ''
> +        In which way to recurse through nixpkgs in most cases you want keep this as the default.
> +        But you can use this to emulate how `hydra` and `search` are going through nixpkgs.

```suggestion
        You can use this to emulate how `hydra` and `search` are going through Nixpkgs.
```
