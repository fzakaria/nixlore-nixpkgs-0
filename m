From: "KainAlive" <KainAlive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_COSMIC_Desktop:_Panel_and_Bar_do_not_show_some_icons_when_u?= =?utf-8?q?sing_the_COSMIC_icon_pack=E2=80=94no_icons_for_COSMIC_apps_appe?= =?utf-8?q?ar_when_using_another_icon_pack?=
Date: Sun, 03 Aug 2025 09:31:23 +0000
Message-ID: <428005.c3148294864@nixpkgs.nixlore.dev>
In-Reply-To: <428005@nixpkgs.nixlore.dev>
References: <428005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428005#issuecomment-3148294864
X-GitHub-Login: KainAlive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[simon@nixos:~]$ systemctl --user show-environment | grep ^XDG_DATA_DIRS && echo "XDG_DATA_DIRS=${XDG_DATA_DIRS}"
XDG_DATA_DIRS=/nix/store/d76c5b9pmswxhins3z4m7xs9swcmi9jz-desktops/share:/home/simon/.local/share/flatpak/exports/share:/var/lib/flatpak/exports/share:/home/simon/.nix-profile/share:/nix/profile/share:/home/simon/.local/state/nix/profile/share:/etc/profiles/per-user/simon/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
XDG_DATA_DIRS=/home/simon/.nix-profile/share:/nix/store/d76c5b9pmswxhins3z4m7xs9swcmi9jz-desktops/share:/home/simon/.local/share/flatpak/exports/share:/var/lib/flatpak/exports/share:/home/simon/.nix-profile/share:/nix/profile/share:/home/simon/.local/state/nix/profile/share:/etc/profiles/per-user/simon/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share:/nix/store/wf16wnd500pqgx73fgwan6nn1ibn058x-cosmic-settings-1.0.0-alpha.7/share:/nix/store/dxc8i5l6b44s9k9dm03xdgwa80g13j31-cosmic-icons-1.0.0-alpha.7/share:/nix/store/zsbj9v1vzgdkk8rirbf8jkf78pjfnc1i-cosmic-applets-1.0.0-alpha.7/share:/nix/store/wf16wnd500pqgx73fgwan6nn1ibn058x-cosmic-settings-1.0.0-alpha.7/share:/nix/store/dxc8i5l6b44s9k9dm03xdgwa80g13j31-cosmic-icons-1.0.0-alpha.7/share
```
