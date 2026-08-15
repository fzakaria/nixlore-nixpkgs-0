From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtexprintf: init at 1.31
Date: Sat, 15 Aug 2026 06:55:00 +0000
Message-ID: <550552.rc3788777578@nixpkgs.nixlore.dev>
In-Reply-To: <550552.patch.fab224be86a5@nixpkgs.nixlore.dev>
References: <550552@nixpkgs.nixlore.dev> <550552.patch.fab224be86a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550552#discussion_r3788777578
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtexprintf/package.nix b/pkgs/by-name/li/libtexprintf/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +      using TeX-like syntax, producing UTF-8 encoded output. It includes the
> +      utftex command-line program and a C library that applications can link
> +      against for printf-style formatted math output. Inspired by asciiTeX,
> +      it supports substantially more TeX syntax via extensive Unicode tables
> +      mapping LaTeX commands to Unicode symbols.
> +    '';
> +    changelog = "https://github.com/bartp5/libtexprintf/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```
I believe based on [this file](https://github.com/bartp5/libtexprintf/blob/main/npmjs/npm-package.json) the package is intended to be plus, not only.
