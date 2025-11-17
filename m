From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Mon, 17 Nov 2025 03:46:34 +0000
Message-ID: <461699.rc2532591458@nixpkgs.nixlore.dev>
In-Reply-To: <461699.patch.ff845382d1fa@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev> <461699.patch.ff845382d1fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699#discussion_r2532591458
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/cataclysm-dda.section.md b/doc/packages/cataclysm-dda.section.md
> @@ -1,100 +1,162 @@
> [...]
> +
> +*`useXdgDir`* (bool; _optional_)
> +: Whether to use XDG_CONFIG_HOME for save data or not
> +: _Default:_ `true`
> +
> +:::{.example #cataclysm-mkCataclysm-example}
> +
> +### Example

Nitpick:

```suggestion
### `cataclysm.mkCataclysm` usage
```

The admonition is already rendered with the word "Example"
