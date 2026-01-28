From: "kurogeek" <kurogeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Inventree: init pkgs, modules
Date: Wed, 28 Jan 2026 06:37:43 +0000
Message-ID: <478011.rc2735073632@nixpkgs.nixlore.dev>
In-Reply-To: <478011.rc2676338842@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev> <478011.rc2676338842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011#discussion_r2735073632
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/inventree.nix b/nixos/modules/services/misc/inventree.nix
> @@ -0,0 +1,321 @@
> [...]
> +        `https://inventree.example.com`. Note that this is not
> +        necessarily the same as the internal URL that the server is
> +        running on - the internal URL will depend entirely on your
> +        server configuration and may be obscured by a reverse proxy or
> +        other such setup.
> +      '';
> +    };
> +    allowedHosts = mkOption {

Removed
