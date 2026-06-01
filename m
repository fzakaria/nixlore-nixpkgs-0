From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 01 Jun 2026 14:23:37 +0000
Message-ID: <487711.rc3334855389@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc3333781042@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc3333781042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3334855389
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/electron-wrap.section.md b/doc/hooks/electron-wrap.section.md
> @@ -0,0 +1,186 @@
> [...]
> +]
> +```
> +Notice that the second argument is the path to the `asar`. When the `ELECTRON_FORCE_IS_PACKAGED` is true, it is the following:
> +```js
> +[
> +  "/nix/store/aaaaaaaaaaaaaaaaaaaaaaaaaaaaa-electron/bin/electron",
> +  "--version"
> +]

Oh, what I wrote is just how I interpreted your above message. So I see now, we force it to be packaged but it is not.
