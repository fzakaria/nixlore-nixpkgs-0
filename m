From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] jetbrains.*-oss: 2025.3 -> 2026.1.2/2026.1.3
Date: Sun, 14 Jun 2026 12:17:56 +0000
Message-ID: <531637.patch.4aed76f842d2@nixpkgs.nixlore.dev>
In-Reply-To: <531637@nixpkgs.nixlore.dev>
References: <531637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531637/commits/4aed76f842d26afc64da7a677c783200c8d33f57
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/ides/idea-oss.nix       |   15 +-
 .../editors/jetbrains/ides/pycharm-oss.nix    |   15 +-
 .../jetbrains/patches/no-download.patch       |   18 +-
 .../editors/jetbrains/source/build.nix        |    4 +-
 .../source/idea_maven_artefacts.json          | 2504 ++++++++++-------
 .../source/pycharm_maven_artefacts.json       | 2504 ++++++++++-------
 6 files changed, 2899 insertions(+), 2161 deletions(-)

[nixlore: this patch is 502431 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/jetbrains/ides/idea-oss.nix b/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
diff --git a/pkgs/applications/editors/jetbrains/patches/no-download.patch b/pkgs/applications/editors/jetbrains/patches/no-download.patch
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
diff --git a/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json b/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json
diff --git a/pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json b/pkgs/applications/editors/jetbrains/source/pycharm_maven_artefacts.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/4aed76f842d26afc64da7a677c783200c8d33f57.patch
