From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labrador: init at 0-unstable-2026-01-05
Date: Fri, 20 Feb 2026 00:41:52 +0000
Message-ID: <477199.rc2830827439@nixpkgs.nixlore.dev>
In-Reply-To: <477199.patch.7e039ff1c859@nixpkgs.nixlore.dev>
References: <477199@nixpkgs.nixlore.dev> <477199.patch.7e039ff1c859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477199#discussion_r2830827439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labrador/package.nix b/pkgs/by-name/la/labrador/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +      desktop application for interfacing with the Labrador hardware.
> +
> +      On NixOS, add `services.udev.packages = [ pkgs.labrador ];` to enable
> +      non-root USB access to the device.
> +    '';
> +    homepage = "https://github.com/espotek-org/Labrador";
> +    license = lib.licenses.gpl3Only;
> +    # maintainers = with lib.maintainers; [ randomizedcoder ];

```suggestion
    maintainers = with lib.maintainers; [ randomizedcoder ];
```
other bits are looking good
