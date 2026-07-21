From: "66HEX" <66HEX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frame-media-converter: init at 0.31.1
Date: Tue, 21 Jul 2026 16:49:31 +0000
Message-ID: <541119.rc3624026206@nixpkgs.nixlore.dev>
In-Reply-To: <541119.rc3612552914@nixpkgs.nixlore.dev>
References: <541119@nixpkgs.nixlore.dev> <541119.rc3612552914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541119#discussion_r3624026206
X-GitHub-Login: 66HEX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frame-media-converter/package.nix b/pkgs/by-name/fr/frame-media-converter/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    install -Dm444 frame-app/resources/app-icons/64x64.png \
> +      $out/share/icons/hicolor/64x64/apps/frame.png
> +    install -Dm444 frame-app/resources/app-icons/128x128.png \
> +      $out/share/icons/hicolor/128x128/apps/frame.png
> +    install -Dm444 frame-app/resources/app-icons/128x128@2x.png \
> +      $out/share/icons/hicolor/256x256/apps/frame.png
> +    install -Dm444 frame-app/resources/app-icons/icon.png \
> +      $out/share/icons/hicolor/512x512/apps/frame.png

Done, thanks. I replaced the repeated install commands with an equivalent loop covering all icon sizes and source filenames
