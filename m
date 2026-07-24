From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysconfig: init at 1.28.0.4712
Date: Fri, 24 Jul 2026 23:01:24 +0000
Message-ID: <544280.rc3648623381@nixpkgs.nixlore.dev>
In-Reply-To: <544280.patch.28286d801bf1@nixpkgs.nixlore.dev>
References: <544280@nixpkgs.nixlore.dev> <544280.patch.28286d801bf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544280#discussion_r3648623381
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysconfig/package.nix b/pkgs/by-name/sy/sysconfig/package.nix
> @@ -0,0 +1,178 @@
> [...]
> +
> +        SysConfig provides an intuitive graphical user interface for
> +        configuring pins, peripherals, radios, software stacks, RTOS, clock
> +        trees and other components, and automatically detects, exposes and
> +        resolves conflicts to speed software development.
> +      '';
> +      homepage = "https://www.ti.com/tool/SYSCONFIG";
> +      license = licenses.unfree;

```suggestion
      license = licenses.unfree;
      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
