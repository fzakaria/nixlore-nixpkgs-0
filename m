From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Wed, 11 Feb 2026 02:17:34 +0000
Message-ID: <487711.rc2791126229@nixpkgs.nixlore.dev>
In-Reply-To: <487711.patch.c046c0c630cf@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.patch.c046c0c630cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r2791126229
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/electron-wrap.section.md b/doc/hooks/electron-wrap.section.md
> @@ -0,0 +1,120 @@
> [...]
> +#### `electronWrapperArgs` {#electron-wrap-hook-args}
> +
> +Controls the arguments to `makeWrapper`.
> +
> +Default flags:
> +- `--inherit-argv0`
> +- `--set-default ELECTRON_IS_DEV 0`
> +- `--set-deafult ELECTRON_FORCE_IS_PACKAGED 1`

```suggestion
- `--set-default ELECTRON_FORCE_IS_PACKAGED 1`
```
