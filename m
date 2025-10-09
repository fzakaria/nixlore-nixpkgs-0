From: "akotro" <akotro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsidp: init at 0.0.4, nixos/tsidp: init module
Date: Thu, 09 Oct 2025 11:46:47 +0000
Message-ID: <446033.rc2416517220@nixpkgs.nixlore.dev>
In-Reply-To: <446033.rc2415556217@nixpkgs.nixlore.dev>
References: <446033@nixpkgs.nixlore.dev> <446033.rc2415556217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446033#discussion_r2416517220
X-GitHub-Login: akotro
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

As opposed to just flattening them at the top level or? Happy to do whatever is common practice.
