From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 29 Jun 2026 19:27:21 +0000
Message-ID: <487711.rc3494206192@nixpkgs.nixlore.dev>
In-Reply-To: <487711.patch.c046c0c630cf@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.patch.c046c0c630cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3494206192
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/electron-wrap.section.md b/doc/hooks/electron-wrap.section.md
> @@ -0,0 +1,166 @@
> [...]
> +  #...
> +}
> +```
> +#### `dontWrapElectron` {#electron-wrap-hook-dont}
> +
> +Control whether the hook is ran or not. Defaults to `false`.
> +
> +If set to false, the hook will not do any detection.

```suggestion
If set to true, the hook will not do any detection.
```
