From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 29 Jun 2026 19:03:31 +0000
Message-ID: <487711.rc3494080189@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc3493554875@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc3493554875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3494080189
X-GitHub-Login: RossSmyth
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

Yeah good enough
