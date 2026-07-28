From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gnome2: drop package set
Date: Tue, 28 Jul 2026 00:09:06 +0000
Message-ID: <544888.rc3661796384@nixpkgs.nixlore.dev>
In-Reply-To: <544888.rc3661405530@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev> <544888.rc3661405530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888#discussion_r3661796384
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/electron-fiddle/package.nix b/pkgs/by-name/el/electron-fiddle/package.nix
> @@ -167,9 +167,6 @@ buildFHSEnv {
>        # for running Electron before 4.0.0 inside
>        fontconfig
>  
> -      # for running Electron before 3.0.0 inside
> -      gnome2.GConf
> -
>        # Electron 2.0.8 is the earliest working version, due to
>        # https://github.com/electron/electron/issues/13972

@whispersofthedawn While not familar with Electron too, I found this: https://github.com/electron/electron/pull/19498 saying Chromium 66 removed GConf (along with dconf) usages, and likely since 3.0.0 ([used Chromium 66](https://releases.electronjs.org/release/v3.0.0)) we don't need GConf anymore
