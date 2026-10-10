From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightcraft: init at 0.13.0
Date: Sat, 10 Oct 2026 16:23:59 +0000
Message-ID: <571423.rc4238324047@nixpkgs.nixlore.dev>
In-Reply-To: <571423.patch.be82f8ac7803@nixpkgs.nixlore.dev>
References: <571423@nixpkgs.nixlore.dev> <571423.patch.be82f8ac7803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571423#discussion_r4238324047
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightcraft/package.nix b/pkgs/by-name/li/lightcraft/package.nix
> @@ -0,0 +1,138 @@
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
  libxrandr,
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
