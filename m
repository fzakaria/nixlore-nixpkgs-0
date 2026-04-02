From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] jetbrains.*-oss: 2025.3 -> 2026.1.2/2026.1.3
Date: Thu, 02 Apr 2026 22:28:19 +0000
Message-ID: <506152.patch.0381bfcb39e3@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152/commits/0381bfcb39e33465b47d594c56a2a73db6d43fd1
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

The whole patch: https://github.com/NixOS/nixpkgs/commit/0381bfcb39e33465b47d594c56a2a73db6d43fd1.patch
