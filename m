From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omniwm: init at 0.6.3
Date: Sun, 16 Aug 2026 16:52:49 +0000
Message-ID: <553034.rc3792271764@nixpkgs.nixlore.dev>
In-Reply-To: <553034.patch.622f9b32a385@nixpkgs.nixlore.dev>
References: <553034@nixpkgs.nixlore.dev> <553034.patch.622f9b32a385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553034#discussion_r3792271764
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omniwm/package.nix b/pkgs/by-name/om/omniwm/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  # No version checks are possible as `omniwmctl version` expects a running OmniWM instance with IPC enabled.
> +
> +  meta = {
> +    description = "MacOS Niri and Hyprland inspired tiling window manager";

nitpick but MacOS should be macOS here
