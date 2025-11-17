From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rauc: init module
Date: Mon, 17 Nov 2025 00:27:04 +0000
Message-ID: <460905.rc2532354555@nixpkgs.nixlore.dev>
In-Reply-To: <460905.rc2523274161@nixpkgs.nixlore.dev>
References: <460905@nixpkgs.nixlore.dev> <460905.rc2523274161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460905#discussion_r2532354555
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/rauc.nix b/nixos/modules/services/hardware/rauc.nix
> @@ -0,0 +1,191 @@
> [...]
> +        description = "RAUC A/B update service";
> +        wants = [ "basic.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        after = [
> +          "dbus.service"
> +        ];
> +        serviceConfig = {
> +          Type = "simple";

Fixed, tests work fine.
