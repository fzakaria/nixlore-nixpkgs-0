From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stoat-desktop: init at 1.1.12; maintainers: add v3rm1n0
Date: Thu, 09 Oct 2025 22:31:00 +0000
Message-ID: <450455.rc2418092975@nixpkgs.nixlore.dev>
In-Reply-To: <450455.patch.e228980722f1@nixpkgs.nixlore.dev>
References: <450455@nixpkgs.nixlore.dev> <450455.patch.e228980722f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450455#discussion_r2418092975
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stoat-desktop/package.nix b/pkgs/by-name/st/stoat-desktop/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Open source user-first chat platform";
> +    homepage = "https://stoat.chat/";
> +    changelog = "https://github.com/stoatchat/for-desktop/releases/tag/v${version}";
> +    license = licenses.agpl3Only;

I don't see it being agpl3Only. Only license I see on the repo is MIT at https://github.com/stoatchat/for-desktop/blob/25506172f2a7f1d45b6ce19f1e1ef4a862b7933d/package.json#L21 You can also ask the author for clarification.
