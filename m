From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-tray-bridge: init at 0.1.0-unstable-2026-02-16
Date: Sun, 15 Mar 2026 20:42:56 +0000
Message-ID: <496570.rc2937324801@nixpkgs.nixlore.dev>
In-Reply-To: <496570.patch.3a151be7e6a0@nixpkgs.nixlore.dev>
References: <496570@nixpkgs.nixlore.dev> <496570.patch.3a151be7e6a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496570#discussion_r2937324801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-tray-bridge/package.nix b/pkgs/by-name/wl/wl-tray-bridge/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    wrapProgram $out/bin/wl-tray-bridge \
> +      --set LD_LIBRARY_PATH ${lib.makeLibraryPath [ wayland ]}
> +  '';
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
> +
> +  meta = {
> +    description = "wl-tray-bridge bridges the gap between the StatusNotifierItem protocols and wayland compositors implementing jay-tray-v1";

```suggestion
    description = "Bridges the gap between the StatusNotifierItem protocols and wayland compositors implementing jay-tray-v1";
```
