From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorcraft: init at 0.17.0
Date: Sat, 10 Oct 2026 14:50:22 +0000
Message-ID: <571429.rc4238006874@nixpkgs.nixlore.dev>
In-Reply-To: <571429.patch.cfb72dfe9ec0@nixpkgs.nixlore.dev>
References: <571429@nixpkgs.nixlore.dev> <571429.patch.cfb72dfe9ec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571429#discussion_r4238006874
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vectorcraft/package.nix b/pkgs/by-name/ve/vectorcraft/package.nix
> @@ -0,0 +1,124 @@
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
