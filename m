From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Sat, 11 Jul 2026 20:30:21 +0000
Message-ID: <535285.rc3564981369@nixpkgs.nixlore.dev>
In-Reply-To: <535285.rc3562933037@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev> <535285.rc3562933037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#discussion_r3564981369
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esphome-device-builder/package.nix b/pkgs/by-name/es/esphome-device-builder/package.nix
> @@ -0,0 +1,190 @@
> [...]
> +    packageOverrides = self: super: {
> +      esphome-device-builder-frontend = super.buildPythonPackage (finalAttrs: {
> +        pname = "esphome-device-builder-frontend";
> +        version = "0.1.194";
> +        pyproject = true;
> +
> +        __structuredAttrs = true;
> +        strictDeps = true;

Thanks, TIL. Fixed
