From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmscon: 9.3.5 -> 10.0.0, nixos/kmscon: RFC42 treatment
Date: Sat, 30 May 2026 19:10:01 +0000
Message-ID: <520693.rc3329176616@nixpkgs.nixlore.dev>
In-Reply-To: <520693.patch.9b9e0a021a03@nixpkgs.nixlore.dev>
References: <520693@nixpkgs.nixlore.dev> <520693.patch.9b9e0a021a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520693#discussion_r3329176616
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -156,40 +177,55 @@ in
> [...]
> -              "model"
> -              "options"
> -              "variant"
> -            ]
> -            && v != ""
> -          ) config.services.xserver.xkb
> -        )
> -      )

Seems like we lost this logic? Now we are only setting the config dir, and kmscon will default to US qwerty.
