From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 01 Jun 2026 14:33:26 +0000
Message-ID: <487711.rc3334924216@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc3333781042@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc3333781042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3334924216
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

I have a funny idea that may fix this
