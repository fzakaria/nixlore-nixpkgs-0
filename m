From: "HeroGamers" <HeroGamers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.qt6ct: KDE theming support missing
Date: Mon, 06 Apr 2026 10:43:24 +0000
Message-ID: <489021.c4191755059@nixpkgs.nixlore.dev>
In-Reply-To: <489021@nixpkgs.nixlore.dev>
References: <489021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489021#issuecomment-4191755059
X-GitHub-Login: HeroGamers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also only recently found out about this, since to fix my Dolphin theming I ended up appending to `~/.config/kdeglobals` to set this:
```toml
[UiSettings]
ColorScheme=CatppuccinMacchiatoPink
```
Which, with qt6ct-kde should be an option called `KColorScheme`.

Found these references:
https://danklinux.com/docs/dankmaterialshell/application-themes#dolphin-file-manager
https://www.reddit.com/r/hyprland/comments/1gobj8c/dolphin_file_manager_font_colors/
