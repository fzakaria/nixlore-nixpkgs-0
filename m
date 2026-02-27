From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-faster-whisper: 2.5.0 -> 3.1.0
Date: Fri, 27 Feb 2026 23:32:31 +0000
Message-ID: <493887.rc2866633009@nixpkgs.nixlore.dev>
In-Reply-To: <493887.rc2865351274@nixpkgs.nixlore.dev>
References: <493887@nixpkgs.nixlore.dev> <493887.rc2865351274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493887#discussion_r2866633009
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
> @@ -40,22 +40,55 @@ in
> [...]
> +
> +            name = mkOption {
> +              type = str;
> +              default = "faster-whisper";
> +              description = ''
> +                The advertised name for zeroconf discovery.
> +              '';
> +            };

Included.
