From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omniwm: init at 0.4.7.4
Date: Thu, 21 May 2026 19:36:26 +0000
Message-ID: <515530.rc3283842592@nixpkgs.nixlore.dev>
In-Reply-To: <515530.r4340058207@nixpkgs.nixlore.dev>
References: <515530@nixpkgs.nixlore.dev> <515530.r4340058207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515530#discussion_r3283842592
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omniwm/package.nix b/pkgs/by-name/om/omniwm/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    ln -s $out/Applications/OmniWM.app/Contents/MacOS/OmniWM $out/bin/OmniWM
> +    ln -s $out/Applications/OmniWM.app/Contents/MacOS/omniwmctl $out/bin/omniwmctl
> +  '';
> +
> +  # No version checks are possible as `omniwmctl version` expects a running OmniWM instance with IPC enabled.
> +
> +  meta = {
> +    description = "MacOS Niri and Hyprland inspired tiling window manager that's developer signed and notorized (safe for managed enterprise environments). Aiming for parity and extra innovation.";

description should be one sentence, you can put this in longDescription if you want
