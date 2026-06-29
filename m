From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 29 Jun 2026 19:04:42 +0000
Message-ID: <487711.rc3494086223@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc3493575154@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc3493575154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3494086223
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/electron-wrap.section.md b/doc/hooks/electron-wrap.section.md
> @@ -0,0 +1,186 @@
> [...]
> +]
> +```
> +In "production mode," Electron drop the `asar` path. Not all apps handle this correctly. The proper way to handle this is the [following code](https://github.com/electron/electron/issues/4690#issuecomment-422617581):
> +```js
> +if (app.isPackaged) {
> +  process.argv.unshift(null);
> +}
> +```

Yeah this was written when I had misunderstood what you had written.
