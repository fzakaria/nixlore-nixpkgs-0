From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spoolman: init service
Date: Mon, 01 Sep 2025 20:21:42 +0000
Message-ID: <435272.rc2314538031@nixpkgs.nixlore.dev>
In-Reply-To: <435272.rc2313287309@nixpkgs.nixlore.dev>
References: <435272@nixpkgs.nixlore.dev> <435272.rc2313287309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435272#discussion_r2314538031
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/spoolman.nix b/nixos/modules/services/misc/spoolman.nix
> @@ -0,0 +1,75 @@
> [...]
> +in
> +{
> +
> +  options.services.spoolman = {
> +
> +    enable = lib.mkEnableOption "Spoolman, a filament spool inventory management system.";
> +
> +    environment = lib.mkOption {

> more examples and a link to upstream documentation would be helpful here, otherwise it feels a bit redundant to using systemd.services.spoolman.environment directly

You got a point!
I've added an example as well as a link to the documentation.

If you still find it redundant, I will remove services.spoolman.environment.

Thank you!!
