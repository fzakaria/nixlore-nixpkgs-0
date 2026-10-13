From: "georgkrause" <georgkrause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/docker-rootless: add option to autoprune on schedule
Date: Tue, 13 Oct 2026 09:32:41 +0000
Message-ID: <445757.rc4256984454@nixpkgs.nixlore.dev>
In-Reply-To: <445757.rc4186758325@nixpkgs.nixlore.dev>
References: <445757@nixpkgs.nixlore.dev> <445757.rc4186758325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445757#discussion_r4256984454
X-GitHub-Login: georgkrause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-rootless.nix b/nixos/modules/virtualisation/docker-rootless.nix
> @@ -101,6 +161,37 @@ in
>          StartLimitBurst = 3;
>        };
>      };
> +
> +    systemd.user.services.docker-prune = {
> +      description = "Prune docker resources";
> +

Since I am running into an error that is fixed by that line I probably did not tested it properly back in the day. I am sorry for the overhead I created for you, @aaravrav, by not doing proper testing on my own in the first place. That's usually not my style.
