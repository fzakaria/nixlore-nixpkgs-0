From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Tue, 14 Jul 2026 12:35:35 +0000
Message-ID: <535285.rc3578979151@nixpkgs.nixlore.dev>
In-Reply-To: <535285.rc3572972249@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev> <535285.rc3572972249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#discussion_r3578979151
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esphome-device-builder/package.nix b/pkgs/by-name/es/esphome-device-builder/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +    updateScript = callPackage ./update.nix { };
> +  };
> +
> +  meta = {
> +    changelog = "https://github.com/esphome/device-builder/releases/tag/${finalAttrs.src.tag}";
> +    description = "ESPHome Device Builder Dashboard ";
> +    homepage = "https://esphome.io/";
> +    license = [ lib.licenses.asl20 ];

done
