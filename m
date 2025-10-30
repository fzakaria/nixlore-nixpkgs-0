From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadlock-mod-manager: init at 0.10.1
Date: Thu, 30 Oct 2025 14:56:05 +0000
Message-ID: <456702.rc2478438962@nixpkgs.nixlore.dev>
In-Reply-To: <456702.r3399938620@nixpkgs.nixlore.dev>
References: <456702@nixpkgs.nixlore.dev> <456702.r3399938620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456702#discussion_r2478438962
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deadlock-modmanager/package.nix b/pkgs/by-name/de/deadlock-modmanager/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +    install -Dm644 src-tauri/icons/128x128.png $out/share/icons/hicolor/128x128/apps/deadlock-modmanager.png
> +    install -Dm644 src-tauri/icons/128x128@2x.png $out/share/icons/hicolor/256x256/apps/deadlock-modmanager.png
> +
> +    mkdir -p $out/share/deadlock-modmanager
> +    cp -r dist $out/share/deadlock-modmanager/
> +
> +    runHook postInstall
> +  '';

Just tested, this works and installs all the icons too.

```suggestion
```
