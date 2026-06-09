From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greenlight-stream: init at 2.4.2
Date: Tue, 09 Jun 2026 14:53:27 +0000
Message-ID: <521460.rc3381620099@nixpkgs.nixlore.dev>
In-Reply-To: <521460@nixpkgs.nixlore.dev>
References: <521460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521460#discussion_r3381620099
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight/package.nix b/pkgs/by-name/gr/greenlight/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +    cp packages/desktop/flatpak/io.github.unknownskl.greenlight.png \
> +      $out/share/icons/hicolor/512x512/apps/greenlight.png
> +  '';
> +
> +  desktopItem = makeDesktopItem {
> +    name = "greenlight";
> +    exec = "greenlight %U";
> +    icon = "${finalAttrs.src}/packages/desktop/flatpak/io.github.unknownskl.greenlight.png";

This should be just the name of the icon file. If it does not work, it is in the wrong directory.
