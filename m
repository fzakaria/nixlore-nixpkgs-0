From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmscon: 9.3.1 -> 9.3.2, nixos/kmscon: run agetty under kmscon
Date: Wed, 18 Mar 2026 13:12:32 +0000
Message-ID: <489469.rc2953349619@nixpkgs.nixlore.dev>
In-Reply-To: <489469.rc2951628571@nixpkgs.nixlore.dev>
References: <489469@nixpkgs.nixlore.dev> <489469.rc2951628571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489469#discussion_r2953349619
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -80,44 +137,45 @@ in
> [...]
> +            "--"
> +            loginScript
> +          ]
> +
> +        ))
>        ];
> -
> -      restartIfChanged = false;

Because it's a nixos-specific option, that influences how switch-to-configuration handles the service.
