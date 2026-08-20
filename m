From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/esphome: convert to new device builder
Date: Thu, 20 Aug 2026 19:53:08 +0000
Message-ID: <550245.rc3824866722@nixpkgs.nixlore.dev>
In-Reply-To: <550245.patch.b318cffd3b33@nixpkgs.nixlore.dev>
References: <550245@nixpkgs.nixlore.dev> <550245.patch.b318cffd3b33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550245#discussion_r3824866722
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/esphome.nix b/nixos/modules/services/home-automation/esphome.nix
> @@ -87,8 +132,8 @@ in
>          using the {option}`services.esphome.environmentFile` option.
>        '';
>        example = {
> -        USERNAME = "reimu";
> -        PASSWORD = "gensokyo9";
> +        ESPHOME_TRUSTED_DOMAINS = "dashboard.example.com";
> +        ESPHOME_REMOTE_BUILD_PORT = "6055";

In conjunction with https://github.com/NixOS/nixpkgs/pull/550245#discussion_r3824863826, this could create confusion as in the current state setting this would not have an effec
