From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypaper-engine: init at 3.0.0
Date: Sat, 13 Jun 2026 20:39:07 +0000
Message-ID: <527401.rc3408577690@nixpkgs.nixlore.dev>
In-Reply-To: <527401.patch.98ada3a54202@nixpkgs.nixlore.dev>
References: <527401@nixpkgs.nixlore.dev> <527401.patch.98ada3a54202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527401#discussion_r3408577690
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waypaper-engine/package.nix b/pkgs/by-name/wa/waypaper-engine/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +    mkdir -p $out/bin $out/share/applications $out/libexec/waypaper-engine/apps/desktop
> +
> +    cp -r node_modules $out/libexec/waypaper-engine
> +    cp -r dist $out/libexec/waypaper-engine/apps/desktop
> +    cp -r dist-electron $out/libexec/waypaper-engine/apps/desktop
> +
> +    for size in 16x16 32x32 64x64 128x128 256x256 512x512; do
> +      mkdir -p "$out/share/icons/hicolor/$size/apps" && cp "build/icons/$size.png" "$out/share/icons/hicolor/$size/apps/waypaper-engine.png"

```suggestion
      mkdir -p "$out/share/icons/hicolor/$size/apps"
      cp "build/icons/$size.png" "$out/share/icons/hicolor/$size/apps/waypaper-engine.png"
```
