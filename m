From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omniwm: init at 0.6.3
Date: Sat, 15 Aug 2026 18:42:11 +0000
Message-ID: <553034.rc3790004827@nixpkgs.nixlore.dev>
In-Reply-To: <553034.patch.622f9b32a385@nixpkgs.nixlore.dev>
References: <553034@nixpkgs.nixlore.dev> <553034.patch.622f9b32a385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553034#discussion_r3790004827
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omniwm/package.nix b/pkgs/by-name/om/omniwm/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  # No version checks are possible as `omniwmctl version` expects a running OmniWM instance with IPC enabled.
> +
> +  meta = {
> +    description = "MacOS Niri and Hyprland inspired tiling window manager.";

description field doesn't need a `.` at the end
```suggestion
    description = "macOS Niri and Hyprland inspired tiling window manager";
```
