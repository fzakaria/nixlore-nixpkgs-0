From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omniwm: init at 0.6.3
Date: Sat, 15 Aug 2026 19:16:22 +0000
Message-ID: <553034.rc3790069313@nixpkgs.nixlore.dev>
In-Reply-To: <553034.patch.622f9b32a385@nixpkgs.nixlore.dev>
References: <553034@nixpkgs.nixlore.dev> <553034.patch.622f9b32a385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553034#discussion_r3790069313
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omniwm/package.nix b/pkgs/by-name/om/omniwm/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  meta = {
> +    description = "MacOS Niri and Hyprland inspired tiling window manager.";
> +    longDescription = "MacOS Niri and Hyprland inspired tiling window manager that's developer signed and notorized (safe for managed enterprise environments). Aiming for parity and extra innovation.";
> +    homepage = "https://github.com/BarutSRB/OmniWM";
> +    license = lib.licenses.gpl2Only;
> +    mainProgram = "OmniWM";
> +    platforms = lib.platforms.darwin;

omniwm doesn't support intel (x86) macs https://github.com/BarutSRB/OmniWM#requirements
```suggestion
    platforms = [ "aarch64-darwin" ];
```
