From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] nixos/fluxer: init module
Date: Tue, 20 Oct 2026 15:29:48 +0000
Message-ID: <574069.rc4326834440@nixpkgs.nixlore.dev>
In-Reply-To: <574069.patch.6c7f2ba5d373@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev> <574069.patch.6c7f2ba5d373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069#discussion_r4326834440
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/fluxer/default.nix b/nixos/modules/services/web-apps/fluxer/default.nix
> @@ -0,0 +1,799 @@
> [...]
> +              };
> +              port = mkOption {
> +                description = "The internal listening port of the app-proxy service";
> +                default = cfg.settings.api.port + 4;
> +                defaultText = lib.literalExpression "cfg.settings.api.port + 4";
> +                example = 8084;
> +              };
> +            };

add types please
