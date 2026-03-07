From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eden: add dependency for theming support
Date: Sat, 07 Mar 2026 17:30:38 +0000
Message-ID: <495267.c4016985393@nixpkgs.nixlore.dev>
In-Reply-To: <495267@nixpkgs.nixlore.dev>
References: <495267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495267#issuecomment-4016985393
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it's this:

```
❯  IFS=:; find -H $QT_PLUGIN_PATH -name KDEPlasmaPlatformTheme6.so
find: ‘/home/masum/.local/share/flatpak/exports/lib/qt-5.15.18/plugins:/home/masum/.local/share/flatpak/exports/lib/qt-6/plugins:/var/lib/flatpak/exports/lib/qt-5.15.18/plugins:/var/lib/flatpak/exports/lib/qt-6/plugins:/home/masum/.nix-profile/lib/qt-5.15.18/plugins:/home/masum/.nix-profile/lib/qt-6/plugins:/nix/profile/lib/qt-5.15.18/plugins:/nix/profile/lib/qt-6/plugins:/home/masum/.local/state/nix/profile/lib/qt-5.15.18/plugins:/home/masum/.local/state/nix/profile/lib/qt-6/plugins:/etc/profiles/per-user/masum/lib/qt-5.15.18/plugins:/etc/profiles/per-user/masum/lib/qt-6/plugins:/nix/var/nix/profiles/default/lib/qt-5.15.18/plugins:/nix/var/nix/profiles/default/lib/qt-6/plugins:/run/current-system/sw/lib/qt-5.15.18/plugins:/run/current-system/sw/lib/qt-6/plugins’: No such file or directory
```

could you try setting `qt.enable` to true? Here's what I use for example: https://github.com/JohnRTitor/nix-conf/blob/876898c2b6c72092d73f65e6bf1918a69a18abca/modules/system/hyprland/default.nix#L37-L41
