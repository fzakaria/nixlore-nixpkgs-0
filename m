From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gpu-screen-recorder: add overlayUI option with UI package
Date: Thu, 09 Jul 2026 14:53:59 +0000
Message-ID: <519117.rc3552583239@nixpkgs.nixlore.dev>
In-Reply-To: <519117.patch.437771eb5962@nixpkgs.nixlore.dev>
References: <519117@nixpkgs.nixlore.dev> <519117.patch.437771eb5962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519117#discussion_r3552583239
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    libxcursor
> +    libglvnd
> +    libpulseaudio
> +    libdrm
> +    dbus
> +    linuxHeaders
> +    wayland
> +    wayland-scanner

Doesn't wayland-scanner go to nativeBuildInputs?
