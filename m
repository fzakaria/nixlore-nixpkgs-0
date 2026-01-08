From: "neko-kai" <neko-kai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] keyd: add pygobject3 and dbus-python to keyd-application-mapper script dependencies
Date: Thu, 08 Jan 2026 17:08:21 +0000
Message-ID: <478140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478140
X-GitHub-Login: neko-kai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script imports dbus (dbus-python) and gi (pygobject3) modules in its KDE support section: https://github.com/rvaiya/keyd/blob/7c0aecb8bfd34dc8642bf4eefd2e59c89e61cec3/scripts/keyd-application-mapper#L177

Add these modules to dependencies to fix KDE support failing silently

---
GitHub: https://github.com/NixOS/nixpkgs/pull/478140
base-commit: 85de22124fa9c4ce32c963c3261f113dbf9918d1
