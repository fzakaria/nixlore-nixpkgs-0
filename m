From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich-kiosk: init module
Date: Wed, 22 Oct 2025 08:13:43 +0000
Message-ID: <451977.rc2450848623@nixpkgs.nixlore.dev>
In-Reply-To: <451977.rc2449916129@nixpkgs.nixlore.dev>
References: <451977@nixpkgs.nixlore.dev> <451977.rc2449916129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451977#discussion_r2450848623
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich-kiosk.nix b/nixos/modules/services/web-apps/immich-kiosk.nix
> @@ -0,0 +1,176 @@
> [...]
> +      type = types.str;
> +      example = "https://immich.example.com";
> +      description = ''
> +        URL of the Immich instance. Must include a port if one is needed.
> +      '';
> +    };
> +
> +    immichApiKeyFile = mkOption {

Special cased as it's a secret that get loaded in via `LoadCredential`
