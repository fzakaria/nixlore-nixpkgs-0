From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinnacle: init at 0.2.4
Date: Sat, 04 Jul 2026 02:28:01 +0000
Message-ID: <482695.rc3522417228@nixpkgs.nixlore.dev>
In-Reply-To: <482695.patch.0a601a67d729@nixpkgs.nixlore.dev>
References: <482695@nixpkgs.nixlore.dev> <482695.patch.0a601a67d729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482695#discussion_r3522417228
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/pinnacle.nix b/nixos/modules/programs/wayland/pinnacle.nix
> @@ -0,0 +1,68 @@
> [...]
> +          };
> +        };
> +      })
> +      (lib.mkIf (!cfg.withUWSM) {
> +        services.displayManager.sessionPackages = [ cfg.package ];
> +      })
> +    ]
> +  );

todo (blocking): add module maintainer metadata

Add `meta.maintainers = with lib.maintainers; [ cassandracomar ];` so the module has the same owner as the package.
