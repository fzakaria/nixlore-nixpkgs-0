From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich-kiosk: init module
Date: Tue, 02 Dec 2025 18:21:50 +0000
Message-ID: <451977.rc2582338532@nixpkgs.nixlore.dev>
In-Reply-To: <451977.patch.a0f178530d93@nixpkgs.nixlore.dev>
References: <451977@nixpkgs.nixlore.dev> <451977.patch.a0f178530d93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451977#discussion_r2582338532
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich-kiosk.nix b/nixos/modules/services/web-apps/immich-kiosk.nix
> @@ -0,0 +1,165 @@
> [...]
> +      example = "/run/secrets/immich-kiosk-password";
> +      description = ''
> +        Optional path to a file containing the kiosk UI password.
> +        See <https://docs.immichkiosk.app/configuration/additional-options/#password> for usage details.
> +      '';
> +    };
> +
> +    port = mkOption {

There is `settings.kiosk.port`.
```suggestion
```
