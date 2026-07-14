From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Tue, 14 Jul 2026 14:51:21 +0000
Message-ID: <535285.rc3580057502@nixpkgs.nixlore.dev>
In-Reply-To: <535285.rc3579960394@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev> <535285.rc3579960394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#discussion_r3580057502
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/esphome/default.nix b/pkgs/development/python-modules/esphome/default.nix
> @@ -0,0 +1,240 @@
> [...]
> +    esphome-dashboard
> +    esphome-glyphsets
> +    freetype-py
> +    icmplib
> +    jinja2
> +    paho-mqtt
> +    pillow
> +    platformio

It was added in https://github.com/NixOS/nixpkgs/pull/205250 but nobody seems to have read my comments about `ESPHOME_USE_SUBPROCESS`.
