From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Thu, 25 Jun 2026 14:41:35 +0000
Message-ID: <527621.rc3475273575@nixpkgs.nixlore.dev>
In-Reply-To: <527621.rc3473737766@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev> <527621.rc3473737766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#discussion_r3475273575
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
> @@ -0,0 +1,442 @@
> [...]
> +              }
> +            ];
> +            description = ''
> +              Each listener can serve multiple resources, and listen on multiple TCP ports or UNIX sockets.
> +            '';
> +          };
> +
> +          database.uri = mkOption {

With extraConfigFiles. I add a note on this even if it is said in the main config comment
