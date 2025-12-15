From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluida-lv2: new package (FluidSynth as an LV2 plugin)
Date: Mon, 15 Dec 2025 20:58:35 +0000
Message-ID: <457790.rc2620828799@nixpkgs.nixlore.dev>
In-Reply-To: <457790.patch.eb4edbad3017@nixpkgs.nixlore.dev>
References: <457790@nixpkgs.nixlore.dev> <457790.patch.eb4edbad3017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457790#discussion_r2620828799
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluida-lv2/package.nix b/pkgs/by-name/fl/fluida-lv2/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    # copy the lv2 files to the output directory:
> +    mkdir -p $out/lib/lv2
> +    cp -r $lv2dir/* $out/lib/lv2/
> +  '';
> +
> +  meta = {
> +    description = "Fluidsynth as LV2 plugin";
> +    homepage = "https://github.com/brummer10/Fluida.lv2";

```suggestion
    homepage = "https://github.com/brummer10/Fluida.lv2";
    changelog = "https://github.com/brummer10/Fluida.lv2/releases/tag/v${finalAttrs.version}";
```
