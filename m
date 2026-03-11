From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Wed, 11 Mar 2026 12:36:02 +0000
Message-ID: <495256.rc2918094299@nixpkgs.nixlore.dev>
In-Reply-To: <495256.rc2911981130@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.rc2911981130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r2918094299
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
> @@ -0,0 +1,142 @@
> [...]
> +
> +    openFirewall = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = "Whether to open the firewall for the specified port.";
> +    };
> +
> +    environment = lib.mkOption {

> The first part of this RFC aims to discourage such options and encourage people to use the settings pattern instead, which can encode the modules configuration file as a structural Nix value.

I think this rfc is mainly for files. These settings are environment variables, which are capital letters in common. Is it really necessary to make it as nix style naming?
