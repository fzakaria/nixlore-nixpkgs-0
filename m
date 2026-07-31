From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: init
Date: Fri, 31 Jul 2026 09:09:01 +0000
Message-ID: <540530.rc3689329326@nixpkgs.nixlore.dev>
In-Reply-To: <540530.rc3669391882@nixpkgs.nixlore.dev>
References: <540530@nixpkgs.nixlore.dev> <540530.rc3669391882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540530#discussion_r3689329326
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/noctalia-greeter.nix b/nixos/modules/services/display-managers/noctalia-greeter.nix
> @@ -0,0 +1,123 @@
> [...]
> +        };
> +      };
> +
> +      services.greetd = {
> +        enable = mkDefault true;
> +        settings.default_session.command = mkDefault "${getExe' cfg.package "noctalia-greeter-session"} ${lib.escapeShellArgs cfg.extraArgs}";
> +      };
> +

Sure thing!
