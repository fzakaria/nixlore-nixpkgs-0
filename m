From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] designcraft: init at 0.20.1
Date: Sat, 10 Oct 2026 15:12:00 +0000
Message-ID: <571440.rc4238089487@nixpkgs.nixlore.dev>
In-Reply-To: <571440.patch.82a6cff9888f@nixpkgs.nixlore.dev>
References: <571440@nixpkgs.nixlore.dev> <571440.patch.82a6cff9888f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571440#discussion_r4238089487
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/designcraft/package.nix b/pkgs/by-name/de/designcraft/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +    libxkbcommon
> +    libx11
> +    libxcb
> +    libxcursor
> +    libxi
> +    wayland
> +    vulkan-loader
> +    libxrandr

```suggestion
  wayland,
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
    dbus
```
