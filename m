From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Wed, 11 Feb 2026 20:10:47 +0000
Message-ID: <487711.rc2795274641@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc2794046901@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc2794046901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r2795274641
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/electron-wrap.section.md b/doc/hooks/electron-wrap.section.md
> @@ -0,0 +1,120 @@
> [...]
> +
> +#### `electronWrapperArgs` {#electron-wrap-hook-args}
> +
> +Controls the arguments to `makeWrapper`.
> +
> +Default flags:
> +- `--inherit-argv0`
> +- `--set-default ELECTRON_IS_DEV 0`

Cool, I'll remove it.
