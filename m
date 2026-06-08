From: "PedroManse" <PedroManse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: settings with typed options
Date: Mon, 08 Jun 2026 00:18:42 +0000
Message-ID: <469020.rc3370335003@nixpkgs.nixlore.dev>
In-Reply-To: <469020.rc3359857210@nixpkgs.nixlore.dev>
References: <469020@nixpkgs.nixlore.dev> <469020.rc3359857210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469020#discussion_r3370335003
X-GitHub-Login: PedroManse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -169,28 +251,21 @@ in
> [...]
>          generic = {
>            enable = true;
>            execCmd = "exec /run/current-system/sw/bin/ly";
>          };
> -
> -        # Set this here instead of 'defaultConfig' so users get eval
> -        # errors when they change it.
> -        ly.settings.tty = 1;

Thanks!
Updated it
