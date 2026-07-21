From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeconnect: add openFirewall option
Date: Tue, 21 Jul 2026 13:09:51 +0000
Message-ID: <543442.rc3622406875@nixpkgs.nixlore.dev>
In-Reply-To: <543442.patch.7008741788d8@nixpkgs.nixlore.dev>
References: <543442@nixpkgs.nixlore.dev> <543442.patch.7008741788d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543442#discussion_r3622406875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/kdeconnect.nix b/nixos/modules/programs/kdeconnect.nix
> @@ -19,23 +20,36 @@
> [...]
> +      description = ''
> +        Whether to open the required TCP and UDP ports (1714-1764) needed by KDE Connect.
> +      '';
> +    };
>    };
> -  config =
> -    let
> -      cfg = config.programs.kdeconnect;

Can we preserve the cfg but move it to the top between the arguments and the attrset where it usually lives?
