From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Mon, 13 Jul 2026 17:58:49 +0000
Message-ID: <535285.rc3572972249@nixpkgs.nixlore.dev>
In-Reply-To: <535285.patch.97581f4d142c@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev> <535285.patch.97581f4d142c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#discussion_r3572972249
X-GitHub-Login: dotlambda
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

```suggestion
    license = lib.licenses.asl20;
```
