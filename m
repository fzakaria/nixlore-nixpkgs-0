From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.radicle: Update documentation
Date: Tue, 24 Mar 2026 09:20:12 +0000
Message-ID: <498543.rc2980149954@nixpkgs.nixlore.dev>
In-Reply-To: <498543.rc2977597337@nixpkgs.nixlore.dev>
References: <498543@nixpkgs.nixlore.dev> <498543.rc2977597337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498543#discussion_r2980149954
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
> @@ -129,7 +129,18 @@ in
> [...]
> +      enable = lib.mkOption {
> +        default = false;
> +        example = true;
> +        description = ''
> +          Whether to enable Radicle Seed Node.
> +
> +          Enabling the service will also add a `rad-system` script to
> +          `environment.systemPackages`. This scripts runs the `rad` command

Oh my, this is getting embarassing :sweat: I really need to integrate a spell checker into my editor. Thanks as always @ju1m
