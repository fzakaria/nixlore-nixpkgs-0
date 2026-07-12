From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Sun, 12 Jul 2026 12:49:32 +0000
Message-ID: <535285.rc3566327100@nixpkgs.nixlore.dev>
In-Reply-To: <535285.rc3562949341@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev> <535285.rc3562949341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#discussion_r3566327100
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esphome-device-builder/package.nix b/pkgs/by-name/es/esphome-device-builder/package.nix
> @@ -0,0 +1,190 @@
> [...]
> +  ];
> +
> +  preCheck = ''
> +    export PATH=$PATH:${
> +      lib.makeBinPath [
> +        esphome
> +        platformio
> +        git

The package won't work without them installed, at least last time I checked.
