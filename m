From: "duckysocks22" <duckysocks22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greenlight-stream: init at 2.4.2
Date: Tue, 19 May 2026 20:12:22 +0000
Message-ID: <521460.rc3269322704@nixpkgs.nixlore.dev>
In-Reply-To: <521460.rc3268791154@nixpkgs.nixlore.dev>
References: <521460@nixpkgs.nixlore.dev> <521460.rc3268791154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521460#discussion_r3269322704
X-GitHub-Login: duckysocks22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight/package.nix b/pkgs/by-name/gr/greenlight/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    mkdir -p $out/share/icons/hicolor/512x512/apps
> +    cp ${appimageContents}/greenlight-desktop.desktop $out/share/applications/${pname}.desktop
> +    cp ${appimageContents}/usr/share/icons/hicolor/512x512/apps/greenlight-desktop.png $out/share/icons/hicolor/512x512/apps/${pname}.png
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace-fail 'Exec=AppRun' 'Exec=${meta.mainProgram}' \
> +      --replace-fail 'Icon=greenlight-desktop' 'Icon=${pname}'
> +  '';
> +  meta = {

I do plan on maintaining this package, I will add myself as the maintainer.
