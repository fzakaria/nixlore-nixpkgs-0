From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filmcraft: init at 0.20.1
Date: Sat, 10 Oct 2026 14:25:43 +0000
Message-ID: <571426.rc4237928611@nixpkgs.nixlore.dev>
In-Reply-To: <571426.patch.ef5b6561c5f7@nixpkgs.nixlore.dev>
References: <571426@nixpkgs.nixlore.dev> <571426.patch.ef5b6561c5f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571426#discussion_r4237928611
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filmcraft/package.nix b/pkgs/by-name/fi/filmcraft/package.nix
> @@ -0,0 +1,129 @@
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
