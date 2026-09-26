From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: add disabledTests support
Date: Sat, 26 Sep 2026 18:35:32 +0000
Message-ID: <552282.rc4112341466@nixpkgs.nixlore.dev>
In-Reply-To: <552282.patch.a1a007571006@nixpkgs.nixlore.dev>
References: <552282@nixpkgs.nixlore.dev> <552282.patch.a1a007571006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552282#discussion_r4112341466
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/meson.section.md b/doc/hooks/meson.section.md
> @@ -92,3 +92,11 @@ Meson setup hook.
> [...]
> +- `disabledTests`
> +
> +#### `disabledTests` {#meson-disabled-tests}
> +
> +Specifies a list of tests to skip in `mesonCheckPhase`.
> +You can optionally specify a subproject using a colon prefix, e.g. `subproject:test_name`.
> +This is not necessary for most projects though since Meson will pick up
> +the main project name as a default if no subproject is specified.

```suggestion
Meson will pick up the main project name as a default if no subproject is specified.
```
[docs nit, entirely up to you] i think it's slightly more clear and reads a tiny bit better if you just drop the first clause.
