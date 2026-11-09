From: "Sandro Marques" <me@sandro.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] papertracker: init at 7.5.1.1348
Date: Mon, 09 Nov 2026 17:44:36 +0000
Message-ID: <585602.patch.d3c5353ddd7d@nixpkgs.nixlore.dev>
In-Reply-To: <585602@nixpkgs.nixlore.dev>
References: <585602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585602/commits/d3c5353ddd7d38187bf2fa42f74d66b176fcb8f3
X-GitHub-Login: SandroHc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages [PaperTracker](https://papertracker.top), a Qt application for controlling PaperTracker's face and eye tracking devices intended to be used with VR headsets.

This package is a bit weird; instead of a tarball, it has to fetch a manifest containing references to all files, then downloads each file individually. It is also, unfortunately, proprietary and non-redistributable.
---
 .../pa/papertracker/70-papertracker.rules     |   11 +
 pkgs/by-name/pa/papertracker/manifest.json    | 8114 +++++++++++++++++
 pkgs/by-name/pa/papertracker/package.nix      |  153 +
 pkgs/by-name/pa/papertracker/update.py        |   65 +
 4 files changed, 8343 insertions(+)
 create mode 100644 pkgs/by-name/pa/papertracker/70-papertracker.rules
 create mode 100644 pkgs/by-name/pa/papertracker/manifest.json
 create mode 100644 pkgs/by-name/pa/papertracker/package.nix
 create mode 100755 pkgs/by-name/pa/papertracker/update.py

[nixlore: this patch is 290707 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/pa/papertracker/70-papertracker.rules b/pkgs/by-name/pa/papertracker/70-papertracker.rules
diff --git a/pkgs/by-name/pa/papertracker/manifest.json b/pkgs/by-name/pa/papertracker/manifest.json
diff --git a/pkgs/by-name/pa/papertracker/package.nix b/pkgs/by-name/pa/papertracker/package.nix
diff --git a/pkgs/by-name/pa/papertracker/update.py b/pkgs/by-name/pa/papertracker/update.py

The whole patch: https://github.com/NixOS/nixpkgs/commit/d3c5353ddd7d38187bf2fa42f74d66b176fcb8f3.patch
