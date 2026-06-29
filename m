From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 29 Jun 2026 17:34:37 +0000
Message-ID: <487711.rc3493596084@nixpkgs.nixlore.dev>
In-Reply-To: <487711.patch.a84cf49a7a27@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.patch.a84cf49a7a27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3493596084
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/hooks/electron-wrap-hook.sh b/pkgs/development/tools/electron/hooks/electron-wrap-hook.sh

```suggestion
    echo '    wrapElectron "$out/share/app.asar" "$out/bin/myApp" --set COOL_ENV 1'
```
