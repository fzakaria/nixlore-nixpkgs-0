From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] reaction: 2.2.1 -> 2.3.0; reaction-plugins: init
Date: Tue, 17 Feb 2026 15:38:52 +0000
Message-ID: <490062.rc2817701377@nixpkgs.nixlore.dev>
In-Reply-To: <490062.rc2817363749@nixpkgs.nixlore.dev>
References: <490062@nixpkgs.nixlore.dev> <490062.rc2817363749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490062#discussion_r2817701377
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/reaction.nix b/nixos/modules/services/security/reaction.nix
> @@ -115,6 +119,19 @@ in
> [...]
> +          default = true;
> +        };
> +      virtual.enable =
> +        mkEnableOption "enable the [virtual](https://reaction.ppom.me/plugins/virtual.html) plugin"
> +        // {
> +          default = true;
> +        };
> +    };

This could be the case for all of reaction's configuration options.
