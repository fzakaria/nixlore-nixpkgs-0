From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nginx: make nginx more configurable with new options
Date: Tue, 30 Jun 2026 21:43:34 +0000
Message-ID: <525211.rc3502003271@nixpkgs.nixlore.dev>
In-Reply-To: <525211.patch.7768c6141dac@nixpkgs.nixlore.dev>
References: <525211@nixpkgs.nixlore.dev> <525211.patch.7768c6141dac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525211#discussion_r3502003271
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -808,6 +828,15 @@ in
> [...]
>        };
>  
> +      daemon = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = ''
> +          Whether NGINX runs in the background (daemon mode) or in the foreground (default).
> +          Note that running nginx in daemon mode requires manual adjustments to the systemd service.

OK I see. But I don't think that supporting cases that aren't covered by the same module doesn't make sense. So I'm 👎  on that approach.
