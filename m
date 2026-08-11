From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] idea,idea-oss: move to intellij-idea,intellij-idea-oss
Date: Tue, 11 Aug 2026 06:53:57 +0000
Message-ID: <551369.patch.e76f845b53b2@nixpkgs.nixlore.dev>
In-Reply-To: <551369@nixpkgs.nixlore.dev>
References: <551369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551369/commits/e76f845b53b2d8c880ebcc54bbd2be6a0f6efa2f
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md          |    5 +-
 .../editors/jetbrains/default.nix             |    8 +-
 .../editors/jetbrains/plugins/tests.nix       |    8 +-
 pkgs/applications/editors/jetbrains/readme.md |   36 +-
 .../editors/jetbrains/updater/updateInfo.json |    4 +-
 pkgs/by-name/id/idea-oss/maven_artefacts.json | 7737 -----------------
 pkgs/by-name/id/idea-oss/package.nix          |   83 -
 pkgs/by-name/id/idea/package.nix              |   81 -
 .../in/intellij-idea-oss/maven_artefacts.json | 7737 +++++++++++++++++
 pkgs/by-name/in/intellij-idea-oss/package.nix |   83 +
 pkgs/by-name/in/intellij-idea/package.nix     |   81 +
 11 files changed, 7933 insertions(+), 7930 deletions(-)
 delete mode 100644 pkgs/by-name/id/idea-oss/maven_artefacts.json
 delete mode 100644 pkgs/by-name/id/idea-oss/package.nix
 delete mode 100644 pkgs/by-name/id/idea/package.nix
 create mode 100644 pkgs/by-name/in/intellij-idea-oss/maven_artefacts.json
 create mode 100644 pkgs/by-name/in/intellij-idea-oss/package.nix
 create mode 100644 pkgs/by-name/in/intellij-idea/package.nix

[nixlore: this patch is 894782 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
diff --git a/pkgs/applications/editors/jetbrains/plugins/tests.nix b/pkgs/applications/editors/jetbrains/plugins/tests.nix
diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
diff --git a/pkgs/applications/editors/jetbrains/updater/updateInfo.json b/pkgs/applications/editors/jetbrains/updater/updateInfo.json
diff --git a/pkgs/by-name/id/idea-oss/maven_artefacts.json b/pkgs/by-name/id/idea-oss/maven_artefacts.json
diff --git a/pkgs/by-name/id/idea-oss/package.nix b/pkgs/by-name/id/idea-oss/package.nix
diff --git a/pkgs/by-name/id/idea/package.nix b/pkgs/by-name/id/idea/package.nix
diff --git a/pkgs/by-name/in/intellij-idea-oss/maven_artefacts.json b/pkgs/by-name/in/intellij-idea-oss/maven_artefacts.json
diff --git a/pkgs/by-name/in/intellij-idea-oss/package.nix b/pkgs/by-name/in/intellij-idea-oss/package.nix
diff --git a/pkgs/by-name/in/intellij-idea/package.nix b/pkgs/by-name/in/intellij-idea/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/e76f845b53b2d8c880ebcc54bbd2be6a0f6efa2f.patch
