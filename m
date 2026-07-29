From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmscon: 10.0.0 -> 10.0.2
Date: Wed, 29 Jul 2026 13:37:30 +0000
Message-ID: <528118.rc3674769249@nixpkgs.nixlore.dev>
In-Reply-To: <528118.patch.4cf9b0aed347@nixpkgs.nixlore.dev>
References: <528118@nixpkgs.nixlore.dev> <528118.patch.4cf9b0aed347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528118#discussion_r3674769249
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -112,11 +114,17 @@ in
>              hwaccel = mkEnableOption "use hardware acceleration for rendering";
>              libseat = mkOption {
>                type = types.bool;
> -              default = true;
> +              default = false;

I think we would need to protect this with stateVersion and add release notes so users are aware of the default change.
