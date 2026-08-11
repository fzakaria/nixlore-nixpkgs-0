From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qaul, qauld: init at 2.0.0-rc.6
Date: Tue, 11 Aug 2026 14:29:24 +0000
Message-ID: <549249.rc3758852395@nixpkgs.nixlore.dev>
In-Reply-To: <549249.rc3756585492@nixpkgs.nixlore.dev>
References: <549249@nixpkgs.nixlore.dev> <549249.rc3756585492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549249#discussion_r3758852395
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qa/qaul/package.nix b/pkgs/by-name/qa/qaul/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    install -Dm644 assets/logo/icon_desktop.png \
> +      $out/share/icons/hicolor/256x256/apps/qaul.png
> +    install -Dm644 assets/logo/logo.svg \
> +      $out/share/icons/hicolor/scalable/apps/qaul.svg
> +  '';
> +
> +  passthru = {
> +    pubspecSource =

Same trick as flet-client-flutter
