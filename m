From: "Etienne Robert" <etiennerobert33@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankama-launcher: 3.14.14 -> 3.15.5
Date: Wed, 09 Sep 2026 17:30:17 +0000
Message-ID: <561673.patch.1181bb22b6c4@nixpkgs.nixlore.dev>
In-Reply-To: <561673@nixpkgs.nixlore.dev>
References: <561673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561673/commits/1181bb22b6c4ab780f2aed2619e6410f58bd3316
X-GitHub-Login: etrobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ankama now serves 3.15.5, so 3.14.14 finds a newer release on startup and
tries to self-update by rewriting $APPIMAGE, which does not exist when the
AppImage is run extracted from the store. It fails with "APPIMAGE env is
not defined" and puts up a blocking "An anomaly has occurred. The Launcher
needs to be restarted." modal over the UI.

The Wayback Machine archives the download URL again, so this takes a new
snapshot as the package comment describes.

Assisted-by: Claude Code (claude-opus-5)
---
[nixlore: this commit changes 54245 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/1181bb22b6c4ab780f2aed2619e6410f58bd3316.patch
