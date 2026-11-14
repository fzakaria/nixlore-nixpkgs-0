From: "VZstless" <VZstless@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omasnap: init at 1.26.3
Date: Sat, 14 Nov 2026 02:54:36 +0000
Message-ID: <587644.rc4571077521@nixpkgs.nixlore.dev>
In-Reply-To: <587644.patch.0a20f0ba66b1@nixpkgs.nixlore.dev>
References: <587644@nixpkgs.nixlore.dev> <587644.patch.0a20f0ba66b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587644#discussion_r4571077521
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omasnap/package.nix b/pkgs/by-name/om/omasnap/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +  meta = {
> +    description = "Fast native Wayland screenshot and annotation overlay for Hyprland";
> +    homepage = "https://github.com/omacom/omasnap";
> +    license = with lib.licenses; [
> +      mit
> +      ofl
> +      isc
> +    ];

Why 3 licenses, it seems that upstream only contains MIT license.
