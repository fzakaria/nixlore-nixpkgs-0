From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Sat, 30 May 2026 10:00:11 +0000
Message-ID: <509610.rc3328539471@nixpkgs.nixlore.dev>
In-Reply-To: <509610.rc3295230228@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.rc3295230228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3328539471
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/autokuma.nix b/nixos/tests/autokuma.nix
> @@ -0,0 +1,98 @@
> [...]
> +              type = "http";
> +            }
> +          ];
> +        };
> +      };
> +
> +      # do not autostart autokuma, start only when done with setup in test
> +      systemd.services.autokuma.wantedBy = lib.mkForce [ ];

how would this be done properly?
