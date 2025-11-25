From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflogs: 8.17.85 -> 8.17.101
Date: Tue, 25 Nov 2025 00:56:08 +0000
Message-ID: <463310.rc2558158911@nixpkgs.nixlore.dev>
In-Reply-To: <463310.patch.3a0c2bb120f4@nixpkgs.nixlore.dev>
References: <463310@nixpkgs.nixlore.dev> <463310.patch.3a0c2bb120f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463310#discussion_r2558158911
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/fflogs/package.nix b/pkgs/by-name/ff/fflogs/package.nix
> @@ -21,8 +21,8 @@ appimageTools.wrapType2 {
>      cp -r ${extracted}/usr/share/icons $out/share/
>      chmod -R +w $out/share/
>      test ! -e $out/share/icons/hicolor/0x0 # check for regression of https://github.com/electron-userland/electron-builder/issues/5294
> -    cp ${extracted}/fflogs.desktop $out/share/applications/
> -    sed -i 's@^Exec=AppRun --no-sandbox@Exec=fflogs@g' $out/share/applications/fflogs.desktop
> +    cp ${extracted}/'FF Logs Uploader.desktop' $out/share/applications/
> +    sed -i 's@^Exec=AppRun --no-sandbox@Exec=fflogs@g' $out/share/applications/'FF Logs Uploader.desktop'

It seems unnecessary to have spaces in the desktop name. Could you change the name to another one?
