From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] nixos/fluxer: init module
Date: Wed, 21 Oct 2026 12:02:03 +0000
Message-ID: <574069.rc4336526023@nixpkgs.nixlore.dev>
In-Reply-To: <574069.rc4326838652@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev> <574069.rc4326838652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069#discussion_r4336526023
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/fluxer/default.nix b/nixos/modules/services/web-apps/fluxer/default.nix
> @@ -0,0 +1,799 @@
> [...]
> +      );
> +      default = { };
> +    };
> +    api = {
> +      enable = mkPartEnableOption "fluxer-api";
> +      user = mkOption {
> +        description = ''
> +          The user to run the fluxer-messages shard service as.

No, this is intentional - the SVC services run in "router" and "shard" mode
