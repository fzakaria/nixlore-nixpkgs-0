From: "efficacy38" <efficacy38@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Mon, 20 Apr 2026 14:51:38 +0000
Message-ID: <494870.rc3111550568@nixpkgs.nixlore.dev>
In-Reply-To: <494870.rc3040548665@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.rc3040548665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3111550568
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/web-service.nix b/nixos/modules/services/backup/kopia/web-service.nix
> @@ -0,0 +1,164 @@
> [...]
> +
> +            tlsKeyFile = lib.mkOption {
> +              type = with lib.types; nullOr str;
> +              default = null;
> +              description = ''
> +                Path to a TLS key file for the Kopia web server.
> +              '';
> +            };

Currently, I want to polish the core functionality backup; it could be the next milestone to enhance this feature. :)
