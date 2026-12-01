From: "Stefano Ponzi" <CharliePrm88@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] intellij-idea-oss: 2025.3.4 -> 2026.1.5.2 and pycharm-oss: 2025.3.3 -> 2026.1.5.2
Date: Tue, 01 Dec 2026 07:44:50 +0000
Message-ID: <595990.patch.75ba92dd0d3d@nixpkgs.nixlore.dev>
In-Reply-To: <595990@nixpkgs.nixlore.dev>
References: <595990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595990/commits/75ba92dd0d3d8391a3f1d5358b2484c86255e963
X-GitHub-Login: CharliePrm88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jetbrains/patches/no-download.patch       |   31 +-
 .../python-process-output-rpc-plugin.patch    |   33 +
 .../editors/jetbrains/source/build.nix        |    5 +-
 .../in/intellij-idea-oss/maven_artefacts.json | 2585 ++++++++++-------
 .../in/intellij-idea-oss/source_args.json     |   15 +-
 .../py/pycharm-oss/maven_artefacts.json       | 2585 ++++++++++-------
 pkgs/by-name/py/pycharm-oss/source_args.json  |   15 +-
 7 files changed, 3110 insertions(+), 2159 deletions(-)
 create mode 100644 pkgs/applications/editors/jetbrains/patches/python-process-output-rpc-plugin.patch

[nixlore: this patch is 517821 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/jetbrains/patches/no-download.patch b/pkgs/applications/editors/jetbrains/patches/no-download.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/python-process-output-rpc-plugin.patch b/pkgs/applications/editors/jetbrains/patches/python-process-output-rpc-plugin.patch
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
diff --git a/pkgs/by-name/in/intellij-idea-oss/maven_artefacts.json b/pkgs/by-name/in/intellij-idea-oss/maven_artefacts.json
diff --git a/pkgs/by-name/in/intellij-idea-oss/source_args.json b/pkgs/by-name/in/intellij-idea-oss/source_args.json
diff --git a/pkgs/by-name/py/pycharm-oss/maven_artefacts.json b/pkgs/by-name/py/pycharm-oss/maven_artefacts.json
diff --git a/pkgs/by-name/py/pycharm-oss/source_args.json b/pkgs/by-name/py/pycharm-oss/source_args.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/75ba92dd0d3d8391a3f1d5358b2484c86255e963.patch
