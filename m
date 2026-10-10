From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] effectcraft: init at 0.26.0
Date: Sat, 10 Oct 2026 15:34:38 +0000
Message-ID: <571432.rc4238165069@nixpkgs.nixlore.dev>
In-Reply-To: <571432.patch.54cb07467945@nixpkgs.nixlore.dev>
References: <571432@nixpkgs.nixlore.dev> <571432.patch.54cb07467945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571432#discussion_r4238165069
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ef/effectcraft/package.nix b/pkgs/by-name/ef/effectcraft/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +    libx11
> +    libxcb
> +    libxcursor
> +    libxi
> +    wayland
> +    vulkan-loader
> +    libxrandr
> +    alsa-lib

```suggestion
  alsa-lib,
  dbus,
  
  nix-update-script,
}:

let
  runtimeDeps = [
    libxkbcommon
    libx11
    libxcb
    libxcursor
    libxi
    wayland
    vulkan-loader
    libxrandr
    alsa-lib
    dbus
```
