From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: settings with typed options
Date: Mon, 07 Sep 2026 04:58:33 +0000
Message-ID: <469020.rc3946659949@nixpkgs.nixlore.dev>
In-Reply-To: <469020.patch.dea39fe3dce6@nixpkgs.nixlore.dev>
References: <469020@nixpkgs.nixlore.dev> <469020.patch.dea39fe3dce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469020#discussion_r3946659949
X-GitHub-Login: h7x4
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

All of the links to `config.ini` seem to be dead.
