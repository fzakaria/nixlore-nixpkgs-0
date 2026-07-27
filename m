From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gnome2: drop package set
Date: Mon, 27 Jul 2026 22:51:21 +0000
Message-ID: <544888.rc3661470644@nixpkgs.nixlore.dev>
In-Reply-To: <544888.rc3661405530@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev> <544888.rc3661405530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888#discussion_r3661470644
X-GitHub-Login: whispersofthedawn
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

added a new comment. is this any better? i'm not particularly familiar with the mechanics of electron that old. would be happy to take any wording updates or other suggestions from someone more familiar than me.
