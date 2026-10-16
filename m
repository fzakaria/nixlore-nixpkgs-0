From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: modernize package
Date: Fri, 16 Oct 2026 12:12:32 +0000
Message-ID: <560431.rc4294516720@nixpkgs.nixlore.dev>
In-Reply-To: <560431.r5547547372@nixpkgs.nixlore.dev>
References: <560431@nixpkgs.nixlore.dev> <560431.r5547547372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560431#discussion_r4294516720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -26,77 +43,57 @@ in
> [...]
> -
> -        ::: {.note}
> -        Those are not inherited by launched applications.
> -        :::
> +        Open the configured GameStream ports on all interfaces. Moonshine is
> +        not designed for public networks; expose it only on a LAN or VPN.
>        '';
>      };

I do not think sorting matters so much here and if we keep the current ordering, the diff is smaller.
