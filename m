From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire-control-center: init at 0.5.0
Date: Thu, 13 Aug 2026 12:55:58 +0000
Message-ID: <552010.rc3775508357@nixpkgs.nixlore.dev>
In-Reply-To: <552010.patch.1c2231783114@nixpkgs.nixlore.dev>
References: <552010@nixpkgs.nixlore.dev> <552010.patch.1c2231783114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552010#discussion_r3775508357
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pipewire-control-center/package.nix b/pkgs/by-name/pi/pipewire-control-center/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    mkdir -p $out/share/applications
> +    substituteAll ${./pipewire-control-center.desktop} $out/share/applications/io.github.knightinfected.PipeWireControlCenter.desktop
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "GTK4/libadwaita audio control center for PipeWire — audio management, signal paths, virtual devices, live patchbay, parametric equalizer, performance monitoring, filter chains, microphone cleanup (echo/noise), HRIR virtual surround, routing snapshots, per-app policies, LADSPA/LV2 effect inserts and more. On the AUR: pipewire-control-center";

Please move this into longDescription and use multiple lines and add a shorter description.
