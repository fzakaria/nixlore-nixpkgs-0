From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 29 Jun 2026 17:23:19 +0000
Message-ID: <487711.rc3493535407@nixpkgs.nixlore.dev>
In-Reply-To: <487711.patch.c046c0c630cf@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.patch.c046c0c630cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3493535407
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/electron-wrap.section.md b/doc/hooks/electron-wrap.section.md
> @@ -0,0 +1,186 @@
> [...]
> +3. All other argument will be appended to the `makeWrapper` call.
> +
> +```nix
> +{
> +  dontElectronWrap = true;
> +  postInstall = ''
> +    mkdir -p "$out/bin"
> +    electronWrap "$out/share/myApp/app.asar" "$out/bin/myApp" --set SOME_ENV 1

```suggestion
    wrapElectron "$out/share/myApp/app.asar" "$out/bin/myApp" --set SOME_ENV 1
```
