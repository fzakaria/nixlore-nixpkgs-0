From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/esphome: convert to new device builder
Date: Sun, 27 Sep 2026 18:02:08 +0000
Message-ID: <550245.rc4116371275@nixpkgs.nixlore.dev>
In-Reply-To: <550245.rc3824792206@nixpkgs.nixlore.dev>
References: <550245@nixpkgs.nixlore.dev> <550245.rc3824792206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550245#discussion_r4116371275
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/esphome.nix b/nixos/modules/services/home-automation/esphome.nix
> @@ -41,13 +57,42 @@ in
> [...]
> -      description = "esphome port";
> +      description = "ESPHome Device Builder HTTP port";
> +    };
> +
> +    remoteBuildOnly = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = "Unconditionally only run the remote build server";

thanks, that sounds better, I took over your wording
