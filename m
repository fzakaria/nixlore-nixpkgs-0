From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modular-services: add portable `process.environment`
Date: Wed, 20 May 2026 12:38:07 +0000
Message-ID: <518860.rc3273951106@nixpkgs.nixlore.dev>
In-Reply-To: <518860.rc3217552345@nixpkgs.nixlore.dev>
References: <518860@nixpkgs.nixlore.dev> <518860.rc3217552345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518860#discussion_r3273951106
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -46,7 +46,29 @@ in
> [...]
> +          service manager. Entries set to `null` are unset (matching the NixOS
> +          systemd `environment` semantics).
> +
> +          Values appear in the rendered unit and may be world-readable. For
> +          secret values, use {option}`process.environmentFile` instead.
> +        '';
> +      };
> +      environmentFile = lib.mkOption {

for the moment i removed `environmentFile`
