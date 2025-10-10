From: "v3rm1n0" <v3rm1n0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stoat-desktop: init at 1.1.12; maintainers: add v3rm1n0
Date: Fri, 10 Oct 2025 10:29:54 +0000
Message-ID: <450455.rc2419303727@nixpkgs.nixlore.dev>
In-Reply-To: <450455.rc2418092975@nixpkgs.nixlore.dev>
References: <450455@nixpkgs.nixlore.dev> <450455.rc2418092975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450455#discussion_r2419303727
X-GitHub-Login: v3rm1n0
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

Is in fact agpl3only, it was just forgotten to add
