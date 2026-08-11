From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreqos: init at 2.2
Date: Tue, 11 Aug 2026 16:45:19 +0000
Message-ID: <549846.rc3759924561@nixpkgs.nixlore.dev>
In-Reply-To: <549846.patch.74ea310f4fe6@nixpkgs.nixlore.dev>
References: <549846@nixpkgs.nixlore.dev> <549846.patch.74ea310f4fe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549846#discussion_r3759924561
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/libreqos.nix b/nixos/tests/libreqos.nix
> @@ -0,0 +1,103 @@
> [...]
> +          };
> +          tuning.stop_irq_balance = false;
> +        };
> +      };
> +
> +      systemd.tmpfiles.rules =
> +        let
> +          network = pkgs.writeText "network.json" (

Shouldn't this be rfc42 too?
