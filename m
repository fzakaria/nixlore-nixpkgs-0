From: "v3rm1n0" <v3rm1n0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stoat-desktop: init at 1.1.12; maintainers: add v3rm1n0
Date: Thu, 09 Oct 2025 22:46:46 +0000
Message-ID: <450455.rc2418112471@nixpkgs.nixlore.dev>
In-Reply-To: <450455.rc2418092975@nixpkgs.nixlore.dev>
References: <450455@nixpkgs.nixlore.dev> <450455.rc2418092975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450455#discussion_r2418112471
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

I'll check that, this was actually just copied over by me from the old package. Altho the server code for stoat is agpl and the previous desktop app to I'll reach out for clarification
