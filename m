From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Thu, 23 Jul 2026 10:36:27 +0000
Message-ID: <535285.rc3637430889@nixpkgs.nixlore.dev>
In-Reply-To: <535285.r4763222463@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev> <535285.r4763222463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#discussion_r3637430889
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/esphome/default.nix b/pkgs/development/python-modules/esphome/default.nix
> @@ -0,0 +1,234 @@
> [...]
> +    colorama
> +    cryptography
> +    esphome-dashboard
> +    esphome-glyphsets
> +    freetype-py
> +    icmplib
> +    jinja2
> +    paho-mqtt_1

Propagating versioned dependencies is likely fine in this case, but it sets a bad precedent. Was `toPythonModule` not sufficient for use as a library?
