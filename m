From: "KainAlive" <KainAlive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_COSMIC_Desktop:_Panel_and_Bar_do_not_show_some_icons_when_u?= =?utf-8?q?sing_the_COSMIC_icon_pack=E2=80=94no_icons_for_COSMIC_apps_appe?= =?utf-8?q?ar_when_using_another_icon_pack?=
Date: Sun, 03 Aug 2025 09:25:41 +0000
Message-ID: <428005.c3148290014@nixpkgs.nixlore.dev>
In-Reply-To: <428005@nixpkgs.nixlore.dev>
References: <428005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428005#issuecomment-3148290014
X-GitHub-Login: KainAlive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[simon@nixos:~]$ systemctl --user show-environment | grep ^XCURSOR_PATH
XCURSOR_PATH=/home/simon/.icons:/home/simon/.local/share/icons:/home/simon/.local/share/flatpak/exports/share/icons:/home/simon/.local/share/flatpak/exports/share/pixmaps:/var/lib/flatpak/exports/share/icons:/var/lib/flatpak/exports/share/pixmaps:/home/simon/.nix-profile/share/icons:/home/simon/.nix-profile/share/pixmaps:/nix/profile/share/icons:/nix/profile/share/pixmaps:/home/simon/.local/state/nix/profile/share/icons:/home/simon/.local/state/nix/profile/share/pixmaps:/etc/profiles/per-user/simon/share/icons:/etc/profiles/per-user/simon/share/pixmaps:/nix/var/nix/profiles/default/share/icons:/nix/var/nix/profiles/default/share/pixmaps:/run/current-system/sw/share/icons:/run/current-system/sw/share/pixmaps
```
