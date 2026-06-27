From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Sat, 27 Jun 2026 13:36:37 +0000
Message-ID: <535285.rc3486105807@nixpkgs.nixlore.dev>
In-Reply-To: <535285.rc3486089352@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev> <535285.rc3486089352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#discussion_r3486105807
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/esphome/default.nix b/pkgs/development/python-modules/esphome/default.nix
> @@ -0,0 +1,261 @@
> [...]
> +    # Call the platformio binary directly instead of `python -m
> +    # esphome.platformio_runner`, which tries to import platformio as a Python
> +    # module.
> +    ./platformio-binary-reference.patch
> +  ];
> +
> +  build-system = [
> +    # with python.pkgs; [

Thanks, fixed.
