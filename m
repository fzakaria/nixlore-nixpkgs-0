From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clash-verge: relax `checkReversePath` in TUN mode
Date: Mon, 01 Jun 2026 10:53:14 +0000
Message-ID: <517118.rc3333543586@nixpkgs.nixlore.dev>
In-Reply-To: <517118.rc3332023645@nixpkgs.nixlore.dev>
References: <517118@nixpkgs.nixlore.dev> <517118.rc3332023645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517118#discussion_r3333543586
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
> @@ -21,7 +21,18 @@
> [...]
> +      description = ''
> +        Whether to set the capabilities required for TUN mode.
> +
> +        Without these capabilities, Clash Verge's DNS settings will not work in TUN mode.
> +
> +        When enabled, reverse path filtering will be set to loose instead of strict.
> +      '';
> +    };

Yes but this is just styling, could you test funtionality wise?
