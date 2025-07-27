From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: $out/share/pixmaps isn't in line with freedesktop specification
Date: Sun, 27 Jul 2025 12:05:37 +0000
Message-ID: <428824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428824
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://specifications.freedesktop.org/icon-theme-spec/latest/#directory_layout. Only `/usr/share/pixmaps` is, `$out/share/pixmaps` isn't. Some launchers/menus might support it (for example, rofi), but some may not (for example, fuzzel). We should always use `$out/share/icons/hicolor/<scale>/apps` instead, as that is added to `$XDG_DATA_DIRS`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428824
