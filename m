From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 29 Jun 2026 19:00:53 +0000
Message-ID: <487711.rc3494068191@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc3493526266@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc3493526266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3494068191
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/electron-wrap.section.md b/doc/hooks/electron-wrap.section.md
> @@ -0,0 +1,186 @@
> [...]
> +
> +#### `electronWrapperArgs` {#electron-wrap-hook-args}
> +
> +Controls the arguments to `makeWrapper`.
> +
> +Default flags:
> +- The `*.asar` file to wrap
> +- `--set-default ELECTRON_FORCE_IS_PACKAGED 1`

You can append flags in bash as long as it is before the hook. There is an example right below this snippet showing so.
