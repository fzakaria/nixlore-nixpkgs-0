From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonora: init at 0.42.0
Date: Mon, 07 Sep 2026 23:18:54 +0000
Message-ID: <559258.rc3953083758@nixpkgs.nixlore.dev>
In-Reply-To: <559258.patch.da3b83150f09@nixpkgs.nixlore.dev>
References: <559258@nixpkgs.nixlore.dev> <559258.patch.da3b83150f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559258#discussion_r3953083758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonora/package.nix b/pkgs/by-name/so/sonora/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +      ]
> +    } $out/bin/sonora
> +    wrapProgram $out/bin/sonora \
> +      --set ALSA_PLUGIN_DIR ${finalAttrs.passthru.alsaPluginDirectory}
> +  '';
> +
> +  passthru = {
> +    updateScript = ./update.sh;

```suggestion
    updateScript = nix-update-script { };
```
