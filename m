From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greenlight-stream: init at 2.4.2
Date: Tue, 19 May 2026 18:49:10 +0000
Message-ID: <521460.rc3268791154@nixpkgs.nixlore.dev>
In-Reply-To: <521460@nixpkgs.nixlore.dev>
References: <521460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521460#discussion_r3268791154
X-GitHub-Login: Chaostheorie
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

If you plan to maintain this package (which you presumably are if you submit this PR), please [add yourself as a maintainer](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer).
