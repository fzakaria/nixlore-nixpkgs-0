From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Tue, 16 Sep 2025 15:19:56 +0000
Message-ID: <442904.rc2352863949@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r2352863949
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
> @@ -0,0 +1,194 @@
> [...]
> +          echo "Copying initial intel data..."
> +          if [ -d "${cfg.package}/var/lib/portmaster/intel" ]; then
> +            cp -r ${cfg.package}/var/lib/portmaster/intel/* /var/lib/portmaster/intel/ || true
> +          else
> +            echo "Warning: No intel data found in package"
> +          fi
> +        fi
> +      '';

We also already have that above.
