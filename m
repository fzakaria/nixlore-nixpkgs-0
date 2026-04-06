From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] me3: init at 0.11.0
Date: Mon, 06 Apr 2026 16:32:37 +0000
Message-ID: <498117.rc3040472024@nixpkgs.nixlore.dev>
In-Reply-To: <498117.patch.a5019cfe3318@nixpkgs.nixlore.dev>
References: <498117@nixpkgs.nixlore.dev> <498117.patch.a5019cfe3318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498117#discussion_r3040472024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/me3/package.nix b/pkgs/by-name/me/me3/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +    postInstall = ''
> +      install -Dm644 ${final.src}/distribution/linux/me3-launch.desktop \
> +        $out/share/applications/me3-launch.desktop
> +      install -Dm644 ${final.src}/distribution/linux/me3.xml \
> +        $out/share/mime/packages/me3.xml
> +      install -Dm644 ${final.src}/distribution/assets/me3.png \
> +        $out/share/icons/hicolor/128x128/apps/me3.png

```suggestion
      install -Dm644 distribution/linux/me3-launch.desktop \
        $out/share/applications/me3-launch.desktop
      install -Dm644 distribution/linux/me3.xml \
        $out/share/mime/packages/me3.xml
      install -Dm644 distribution/assets/me3.png \
        $out/share/icons/hicolor/128x128/apps/me3.png
```
