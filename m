From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Thu, 25 Jun 2026 10:16:13 +0000
Message-ID: <527621.rc3473595823@nixpkgs.nixlore.dev>
In-Reply-To: <527621.patch.0bb6415b550b@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev> <527621.patch.0bb6415b550b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#discussion_r3473595823
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
> @@ -0,0 +1,442 @@
> [...]
> +                          host = mkOption {
> +                            type = types.nullOr types.str;
> +                            description = ''
> +                              Listen on the given host.
> +                            '';
> +                          };
> +                          port = mkOption {
> +                            type = types.nullOr types.ints.unsigned;

`types.port` is more suitable here.
