From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsidp: init at 0.0.4, nixos/tsidp: init module
Date: Thu, 09 Oct 2025 04:45:17 +0000
Message-ID: <446033.rc2415556217@nixpkgs.nixlore.dev>
In-Reply-To: <446033.patch.7e5920bcf3b7@nixpkgs.nixlore.dev>
References: <446033@nixpkgs.nixlore.dev> <446033.patch.7e5920bcf3b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446033#discussion_r2415556217
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tsidp.nix b/nixos/modules/services/security/tsidp.nix
> @@ -0,0 +1,245 @@
> [...]
> +        TS_AUTH_KEY=YOUR_TAILSCALE_AUTHKEY
> +      '';
> +      default = null;
> +      example = "/run/secrets/tsidp";
> +    };
> +
> +    settings = mkOption {
> +      type = submodule {

This probably doesn't need to be a submodule.
