From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] c3nav: init at 39c3; nixos/c3nav: init
Date: Thu, 02 Jul 2026 13:22:34 +0000
Message-ID: <534671.rc3513340592@nixpkgs.nixlore.dev>
In-Reply-To: <534671.rc3513097294@nixpkgs.nixlore.dev>
References: <534671@nixpkgs.nixlore.dev> <534671.rc3513097294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534671#discussion_r3513340592
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/c3nav.nix b/nixos/modules/services/web-apps/c3nav.nix
> @@ -0,0 +1,484 @@
> [...]
> +          };
> +        };
> +      };
> +      default = { };
> +      description = ''
> +        C3nav configuration as a Nix attribute set. All settings can also be passed
> +        from the environment.
> +      '';

I did not find any documentation and looked up all settings in source code.
