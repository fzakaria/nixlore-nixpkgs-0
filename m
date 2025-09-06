From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_000/100]_GNOME:_48_=E2=86=92_49?=
Date: Sat, 06 Sep 2025 17:34:24 +0000
Message-ID: <440720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440720
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This draft PR starts update work for the upcoming GNOME 49 release.

- Schedule: https://release.gnome.org/calendar/ Release: 2025-09-13
- Project: https://github.com/orgs/NixOS/projects/101
- Previous major releases: https://github.com/NixOS/nixpkgs/pull/386514
- Tool for reviewing changes: https://github.com/jtojnar/nonemast
- Release announcement:
- Hydra jobset: TBD

### Major changes

- UNIX specific Gio API moved to GioUnix https://gitlab.gnome.org/GNOME/glib/-/issues/3744
- GI bindings might use wrong getter https://gitlab.gnome.org/GNOME/gobject-introspection/-/merge_requests/529
- pygobject3 switched to libgirepository-2.0, there are downstream reports of some libpeas plugins breaking https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1099164
- gdk-pixbuf disabled thumbnailer by default https://github.com/GNOME/gdk-pixbuf/commit/e110b0b23995da73990130c480f5b6b240e78a26
- gdm switched to dynamic users for greeter sessions https://gitlab.gnome.org/GNOME/gdm/-/merge_requests/289

### How to help

TBD

### Depends on

https://github.com/NixOS/nixpkgs/pull/422662

---
GitHub: https://github.com/NixOS/nixpkgs/pull/440720
base-commit: 9629ba62cc9cfe62f819d692932ffcdbd911bf77
