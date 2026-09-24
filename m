From: "PedroManse" <PedroManse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: settings with typed options
Date: Thu, 24 Sep 2026 02:14:15 +0000
Message-ID: <469020.rc4089129653@nixpkgs.nixlore.dev>
In-Reply-To: <469020.rc3946659949@nixpkgs.nixlore.dev>
References: <469020@nixpkgs.nixlore.dev> <469020.rc3946659949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469020#discussion_r4089129653
X-GitHub-Login: PedroManse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -70,25 +80,95 @@ in
> [...]
> +          clock = "%d/%m/%Y";
> +          bigclock = "en";
> +          bigclock_seconds = true;
>          };
> +
>          description = ''
> -          Extra settings merged in and overwriting defaults in config.ini.
> +          Configuration for ly. Check https://codeberg.org/fairyglade/ly/src/branch/master/res/config.ini

I just manually added the current tag instead of the master branch. The newest version uses lua instead of ini.

I tried using the package's version but I couldn't build the manual that way. Is it correct to manually update the link or there's a way to tie it to the package's version?
