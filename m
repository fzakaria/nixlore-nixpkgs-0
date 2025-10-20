From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sickbeard: rename module to sickgear
Date: Mon, 20 Oct 2025 03:28:54 +0000
Message-ID: <453697.rc2443740690@nixpkgs.nixlore.dev>
In-Reply-To: <453697.patch.e72181acdd4a@nixpkgs.nixlore.dev>
References: <453697@nixpkgs.nixlore.dev> <453697.patch.e72181acdd4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453697#discussion_r2443740690
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sickgear.nix b/nixos/modules/services/misc/sickgear.nix
> @@ -0,0 +1,102 @@
> [...]
> +  imports = [
> +    (lib.mkRenamedOptionModule [ "services" "sickbeard" ] [ "services" "sickgear" ])
> +  ];
> +
> +  ###### interface
> +
> +  options = {
> +    services.sickgear = {

Renaming `services.sickbeard`, `users.users.sickbeard`, `users.groups.sickbeard` and `ids.{uids,gids}.sickbeard` are all backwards incompatible changes. Should include a release note
