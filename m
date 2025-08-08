From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mphidflash: init at version 1.8
Date: Fri, 08 Aug 2025 18:45:49 +0000
Message-ID: <426213.rc2263773786@nixpkgs.nixlore.dev>
In-Reply-To: <426213.patch.f8a133b21b2b@nixpkgs.nixlore.dev>
References: <426213@nixpkgs.nixlore.dev> <426213.patch.f8a133b21b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426213#discussion_r2263773786
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mphidflash/package.nix b/pkgs/by-name/mp/mphidflash/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    mkdir -p $out/bin
> +    cp binaries/mphidflash-1.8-linux-64 $out/bin/mphidflash
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "'mphidflash' is a simple command-line tool for communicating with Microchips USB HID-Bootloader and downloading new firmware.";

```suggestion
    description = "Command-line tool for communicating with Microchips USB HID-Bootloader and downloading new firmware";
```
Not start with the package name.
Not end with a period (or any punctuation for that matter).
