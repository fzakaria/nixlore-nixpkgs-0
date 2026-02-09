From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysfcgal: init at 2.2.0
Date: Mon, 09 Feb 2026 08:55:43 +0000
Message-ID: <488613.rc2781390984@nixpkgs.nixlore.dev>
In-Reply-To: <488613.patch.93afc5107575@nixpkgs.nixlore.dev>
References: <488613@nixpkgs.nixlore.dev> <488613.patch.93afc5107575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488613#discussion_r2781390984
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysfcgal/default.nix b/pkgs/development/python-modules/pysfcgal/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    owner = "sfcgal";
> +    repo = "pysfcgal";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-/G6yC7u2CYM7D9xO2IOB8+AjWc4ErzTIdvHmwGRxXBc=";
> +  };
> +
> +  strictDeps = true;
> +

[Enabled by default for python](https://github.com/NixOS/nixpkgs/blob/d42b5f93456138480b5949caee7e8ecfb21d9904/pkgs/development/interpreters/python/mk-python-derivation.nix#L151-L152)


```suggestion
```
