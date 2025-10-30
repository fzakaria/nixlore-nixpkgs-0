From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadlock-mod-manager: init at 0.10.1
Date: Thu, 30 Oct 2025 00:22:48 +0000
Message-ID: <456702.rc2476060069@nixpkgs.nixlore.dev>
In-Reply-To: <456702@nixpkgs.nixlore.dev>
References: <456702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456702#discussion_r2476060069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deadlock-modmanager/package.nix b/pkgs/by-name/de/deadlock-modmanager/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +
> +    # Install the binary (we're still in apps/desktop from buildPhase)
> +    install -Dm755 src-tauri/target/release/deadlock-mod-manager $out/bin/${pname}
> +
> +    # Install icons
> +    install -Dm644 src-tauri/icons/32x32.png $out/share/icons/hicolor/32x32/apps/${pname}.png
> +    install -Dm644 src-tauri/icons/128x128.png $out/share/icons/hicolor/128x128/apps/${pname}.png
> +    install -Dm644 src-tauri/icons/128x128@2x.png $out/share/icons/hicolor/256x256/apps/${pname}.png

```suggestion
    install -Dm755 src-tauri/target/release/deadlock-mod-manager $out/bin/deadlock-modmanager

    install -Dm644 src-tauri/icons/32x32.png $out/share/icons/hicolor/32x32/apps/deadlock-modmanager.png
    install -Dm644 src-tauri/icons/128x128.png $out/share/icons/hicolor/128x128/apps/deadlock-modmanager.png
    install -Dm644 src-tauri/icons/128x128@2x.png $out/share/icons/hicolor/256x256/apps/deadlock-modmanager.png
```
