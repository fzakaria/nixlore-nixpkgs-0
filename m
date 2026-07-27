From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gnome2: drop package set
Date: Mon, 27 Jul 2026 22:38:30 +0000
Message-ID: <544888.rc3661405530@nixpkgs.nixlore.dev>
In-Reply-To: <544888.patch.8eca3be79950@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev> <544888.patch.8eca3be79950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888#discussion_r3661405530
X-GitHub-Login: andersk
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

If you delete a dependency needed by Electron before 3.0.0, then Electron 2.0.8 is no longer the earliest working version.
