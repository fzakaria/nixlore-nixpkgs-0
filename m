From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Sat, 11 Jul 2026 02:27:29 +0000
Message-ID: <535285.rc3562933037@nixpkgs.nixlore.dev>
In-Reply-To: <535285.patch.97581f4d142c@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev> <535285.patch.97581f4d142c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#discussion_r3562933037
X-GitHub-Login: dotlambda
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

```suggestion
```
That's the default for Python packages.
