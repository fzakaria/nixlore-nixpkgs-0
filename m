From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] nixos/fluxer: init module
Date: Tue, 20 Oct 2026 15:31:22 +0000
Message-ID: <574069.rc4326850797@nixpkgs.nixlore.dev>
In-Reply-To: <574069.patch.6c7f2ba5d373@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev> <574069.patch.6c7f2ba5d373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069#discussion_r4326850797
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/fluxer/default.nix b/nixos/modules/services/web-apps/fluxer/default.nix
> @@ -0,0 +1,799 @@
> [...]
> +        Valkey for use with fluxer.
> +
> +        This internally uses the redis module with a package override
> +        for valkey. If you have other redis instances running, consider
> +        leaving this option disabled and configuring valkey manually.
> +      '';
> +      meilisearch = {
> +        enable = lib.mkEnableOption "Meilisearch for use with fluxer.";

remove the trailing dot, one is added automatically
