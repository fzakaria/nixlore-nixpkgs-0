From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labrador: init at 0-unstable-2026-01-05
Date: Tue, 06 Jan 2026 13:35:04 +0000
Message-ID: <477199.rc2664948477@nixpkgs.nixlore.dev>
In-Reply-To: <477199.patch.7e039ff1c859@nixpkgs.nixlore.dev>
References: <477199@nixpkgs.nixlore.dev> <477199.patch.7e039ff1c859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477199#discussion_r2664948477
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labrador/package.nix b/pkgs/by-name/la/labrador/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +      cp Labrador $out/bin/labrador
> +    fi
> +
> +    # Install firmware
> +    mkdir -p $out/share/EspoTek/Labrador/firmware
> +    cp resources/firmware/labrafirm* $out/share/EspoTek/Labrador/firmware/
> +
> +    # Install waveforms

```suggestion
    mkdir -p $out/share/EspoTek/Labrador/firmware
    cp resources/firmware/labrafirm* $out/share/EspoTek/Labrador/firmware/

```
