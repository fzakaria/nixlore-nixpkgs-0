From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playit: init at 2.1.0, nixos/playit: init module
Date: Wed, 18 Nov 2026 15:44:42 +0000
Message-ID: <587981.rc4616706018@nixpkgs.nixlore.dev>
In-Reply-To: <587981.rc4616416826@nixpkgs.nixlore.dev>
References: <587981@nixpkgs.nixlore.dev> <587981.rc4616416826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587981#discussion_r4616706018
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/playit.nix b/nixos/modules/services/networking/playit.nix
> @@ -0,0 +1,121 @@
> [...]
> +      default = false;
> +      description = ''
> +        Whether to enable the playit agent, which tunnels local game servers to the internet.
> +
> +        Tunnels and their public addresses are configured on the
> +        [playit.gg website](https://playit.gg/account/tunnels), not in this module.
> +      '';
> +    };

I think some people think `lib.mkEnableOption` was a mistake to create in the first place. I personally don't really care how it's done, just trying to think of maintenance long-term. It works as it is now, so don't feel like you need to change it.
