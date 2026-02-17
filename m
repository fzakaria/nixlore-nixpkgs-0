From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Tue, 17 Feb 2026 17:38:32 +0000
Message-ID: <491344.rc2818241966@nixpkgs.nixlore.dev>
In-Reply-To: <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r2818241966
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,284 @@
> [...]
> +        startupWMClass = "Vortex";
> +        categories = ["Game"];
> +        mimeTypes = ["x-scheme-handler/nxm"];
> +      })
> +    ];
> +
> +    meta = {
> +      description = "The elegant, powerful, and open-source mod manager from Nexus Mods";

As per https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes,

> - Not start with the definite or an indefinite article.

"the" is the definite article. We can't replace with "an", as that is the indefinite article.

```suggestion
      description = "Elegant, powerful, and open-source mod manager from Nexus Mods";
```

We should also:

> - Provide factual information.
>   - Avoid subjective language.

So

```suggestion
      description = "Open-source mod manager from Nexus Mods";
```
