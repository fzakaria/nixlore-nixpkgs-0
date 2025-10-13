From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: fix compilation for esp-idf framework devices
Date: Mon, 13 Oct 2025 19:41:40 +0000
Message-ID: <451760.rc2427185611@nixpkgs.nixlore.dev>
In-Reply-To: <451760.patch.58ff8a7e7213@nixpkgs.nixlore.dev>
References: <451760@nixpkgs.nixlore.dev> <451760.patch.58ff8a7e7213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451760#discussion_r2427185611
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
> @@ -180,20 +169,21 @@ python.pkgs.buildPythonApplication rec {
> [...]
> +      inherit (nixosTests) esphome-dashboard;
> +    };
>    };
>  
>    meta = {
>      changelog = "https://github.com/esphome/esphome/releases/tag/${version}";
> -    description = "Make creating custom firmwares for ESP32/ESP8266 super easy";
> +    description = "ESPHome is a system to control your ESP8266/ESP32 by simple yet powerful configuration files and control them remotely through Home Automation systems.";

Please follow the contributing guidelines.
