From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] cleanup
Date: Thu, 02 Apr 2026 22:28:27 +0000
Message-ID: <506152.patch.dee8c4c568b3@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152/commits/dee8c4c568b3227f30d06b516bc0240e019acbe3
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/ides/idea-oss.nix       |   46 +-
 .../editors/jetbrains/ides/pycharm-oss.nix    |   46 +-
 .../editors/jetbrains/patches/package.nix     |  175 -
 .../editors/jetbrains/source/bazel.nix        |   38 +-
 .../editors/jetbrains/source/build.nix        |   75 +-
 .../source/idea_maven_artefacts.json          | 8107 -----------------
 .../source/pycharm_maven_artefacts.json       | 8107 -----------------
 7 files changed, 96 insertions(+), 16498 deletions(-)
 delete mode 100644 pkgs/applications/editors/jetbrains/patches/package.nix
 delete mode 100644 pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json
 delete mode 100644 pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json

[nixlore: this patch is 938377 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/jetbrains/ides/idea-oss.nix b/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
diff --git a/pkgs/applications/editors/jetbrains/patches/package.nix b/pkgs/applications/editors/jetbrains/patches/package.nix
diff --git a/pkgs/applications/editors/jetbrains/source/bazel.nix b/pkgs/applications/editors/jetbrains/source/bazel.nix
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
diff --git a/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json b/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json
diff --git a/pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json b/pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/dee8c4c568b3227f30d06b516bc0240e019acbe3.patch
