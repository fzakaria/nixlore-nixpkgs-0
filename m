From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microsoft-edge, msedgedriver: refactor, add darwin support
Date: Sat, 26 Sep 2026 15:40:19 +0000
Message-ID: <565662.rc4111851274@nixpkgs.nixlore.dev>
In-Reply-To: <565662.patch.143592c31304@nixpkgs.nixlore.dev>
References: <565662@nixpkgs.nixlore.dev> <565662.patch.143592c31304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565662#discussion_r4111851274
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
> @@ -152,124 +172,182 @@ let
> [...]
> -    libuuid
> +  ]
> +  ++ lib.optional pulseSupport libpulseaudio
> +  ++ lib.optional libvaSupport libva
> +  ++ [
>      gtk3
>      gtk4
> +  ]

Is this intentional/why is this not with the other unconditionally included deps?
