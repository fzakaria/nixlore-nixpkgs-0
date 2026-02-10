From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Tue, 10 Feb 2026 22:01:58 +0000
Message-ID: <487711.rc2790503799@nixpkgs.nixlore.dev>
In-Reply-To: <487711.patch.c046c0c630cf@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.patch.c046c0c630cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r2790503799
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/electron-wrap.section.md b/doc/hooks/electron-wrap.section.md
> @@ -0,0 +1,122 @@
> [...]
> +Note that this wrapper is currently `makeWrapper`, but that should not be relied upon as it may be changed to `makeBinaryWrapper` in the future.
> +
> +Default flags:
> +- `--inherit-argv0`
> +- `--set-default ELECTRON_IS_DEV 0`
> +- `--set-deafult ELECTRON_FORCE_IS_PACKAGED 1`
> +- The `*.asar` file to wrap
> +- Wayland detection related flags

```suggestion
```
