From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liberaforms: init at 4.11.2; init NixOS module and test
Date: Wed, 25 Nov 2026 08:08:12 +0000
Message-ID: <568938.rc4692026325@nixpkgs.nixlore.dev>
In-Reply-To: <568938.rc4596684154@nixpkgs.nixlore.dev>
References: <568938@nixpkgs.nixlore.dev> <568938.rc4596684154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568938#discussion_r4692026325
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/liberaforms/reverse-proxy.nix b/nixos/modules/services/networking/liberaforms/reverse-proxy.nix
> @@ -0,0 +1,182 @@
> [...]
> +            };
> +            "/metrics" = {
> +              return = 404;
> +            };
> +          };
> +        }
> +        (lib.mkIf (cfg.reverseProxy.ssl != null) {
> +          forceSSL = lib.mkDefault cfg.reverseProxy.ssl;

Done.
