From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 29 Jun 2026 17:26:59 +0000
Message-ID: <487711.rc3493554875@nixpkgs.nixlore.dev>
In-Reply-To: <487711.patch.c046c0c630cf@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.patch.c046c0c630cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3493554875
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/electron-wrap.section.md b/doc/hooks/electron-wrap.section.md
> @@ -0,0 +1,186 @@
> [...]
> +}
> +```
> +
> +#### `electronWrapPackaged` {#electron-wrap-hook-is-packaged}
> +
> +Controls whether the Electron pacakged is told it is in a production package.
> +This variable is defauled to `true`, so if the attribute is not set, it is assumed that
> +the app is told to run in production mode.

Other than the typos, this section should probably clear up what "production" means. Also, the variable name is pretty bad, maybe `wrapElectronForcePackaged`?

```suggestion
#### `wrapElectronForcePackaged` {#wrap-electron-hook-force-packaged}

Controls whether the Electron package is told it is in a production package.
This variable is defaulted to `true`, so if the attribute is not set, it is assumed that
the app is told to run in production mode.
```
