From: "Xophmeister" <Xophmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improve chicken and egg cross compilation
Date: Fri, 09 Oct 2026 20:24:51 +0000
Message-ID: <571984.rc4234253859@nixpkgs.nixlore.dev>
In-Reply-To: <571984.patch.93db0da9bf95@nixpkgs.nixlore.dev>
References: <571984@nixpkgs.nixlore.dev> <571984.patch.93db0da9bf95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571984#discussion_r4234253859
X-GitHub-Login: Xophmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/chicken.section.md b/doc/languages-frameworks/chicken.section.md
> @@ -38,15 +38,43 @@ might write:
> [...]
> +to build against them in `dev`.
> +
> +## Cross-Compilation {#sec-chicken-cross}
> +
> +The example above and the eggs of CHICKEN 5 and 6 cross-compile, for example
> +`pkgsCross.aarch64-multiplatform.chickenPackages_5.chickenEggs.base64`. Give
> +eggs in `buildInputs` only, as for a native build. Compiling `(import foo)`
> +loads the import library of `foo` into the compiler, so the cross chicken needs

Nitpick:
```suggestion
loads the import library of `foo` into the compiler, so the cross CHICKEN needs
```

The lowercase form exists in comments, too, but that would be a nit too far!!
