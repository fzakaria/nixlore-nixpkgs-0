From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: add disabledTests support
Date: Sun, 27 Sep 2026 08:01:10 +0000
Message-ID: <552282.rc4114580597@nixpkgs.nixlore.dev>
In-Reply-To: <552282.rc4112341466@nixpkgs.nixlore.dev>
References: <552282@nixpkgs.nixlore.dev> <552282.rc4112341466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552282#discussion_r4114580597
X-GitHub-Login: hesiod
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

Thanks, I agree that your version reads better!
