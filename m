From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandora-launcher: init at 5.2.2
Date: Sat, 02 May 2026 16:33:48 +0000
Message-ID: <510425.rc3176908848@nixpkgs.nixlore.dev>
In-Reply-To: <510425.rc3176087849@nixpkgs.nixlore.dev>
References: <510425@nixpkgs.nixlore.dev> <510425.rc3176087849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510425#discussion_r3176908848
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    desktopName = "Pandora Launcher";
> +    genericName = "Unofficial Minecraft Launcher";
> +    exec = "pandora_launcher";
> +    icon = "pandora_launcher";
> +  });
> +
> +  postInstall = ''
> +    install -Dm444 package/windows_icons/icon_256x256.png $out/share/icons/hicolor/256x256/apps/pandora_launcher.png

Yes, I'll use the SVG at `package/windows.svg` 😅
