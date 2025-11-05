From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-gnome-theme: init at 143
Date: Wed, 05 Nov 2025 09:42:38 +0000
Message-ID: <458685.rc2493712537@nixpkgs.nixlore.dev>
In-Reply-To: <458685.patch.f7af868c6530@nixpkgs.nixlore.dev>
References: <458685@nixpkgs.nixlore.dev> <458685.patch.f7af868c6530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458685#discussion_r2493712537
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefox-gnome-theme/package.nix b/pkgs/by-name/fi/firefox-gnome-theme/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +      This theme follows latest GNOME Adwaita style.
> +    '';
> +    homepage = "https://github.com/rafaelmardojai/firefox-gnome-theme";
> +    downloadPage = "https://github.com/rafaelmardojai/firefox-gnome-theme/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.unlicense;
> +    maintainers = [ lib.maintainers.nekowinston ];
> +    platforms = lib.platforms.all;
> +    mainProgram = "install.sh";

it's a build script
```suggestion

```
