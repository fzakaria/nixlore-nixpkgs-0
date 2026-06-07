From: "PedroManse" <PedroManse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: settings with typed options
Date: Sun, 07 Jun 2026 14:19:52 +0000
Message-ID: <469020.rc3369505900@nixpkgs.nixlore.dev>
In-Reply-To: <469020.rc3359857210@nixpkgs.nixlore.dev>
References: <469020@nixpkgs.nixlore.dev> <469020.rc3359857210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469020#discussion_r3369505900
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

I don't understand why the user should not be able to set the tty.
I tested it on my setup and changing it works fine.

Is there a problem or standard I don't know about?
