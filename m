From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Sat, 27 Jun 2026 22:40:36 +0000
Message-ID: <535285.rc3486920497@nixpkgs.nixlore.dev>
In-Reply-To: <535285.rc3486103870@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev> <535285.rc3486103870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#discussion_r3486920497
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/esphome/default.nix b/pkgs/development/python-modules/esphome/default.nix
> @@ -0,0 +1,261 @@
> [...]
> +  python,
> +}:
> +
> +let
> +  # NOTE 2026-06-25: Legacy dashboard will be removed in next major release after 2026.6.x
> +  esphome-dashboard = callPackage ./dashboard.nix { };
> +
> +  paho-mqtt-1_6_1 = paho-mqtt.overridePythonAttrs (oldAttrs: rec {

Done.
