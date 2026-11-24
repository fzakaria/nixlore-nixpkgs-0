From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intellij-idea-oss: 2025.3.4 -> 2026.3
Date: Tue, 24 Nov 2026 01:57:52 +0000
Message-ID: <592379.patch.a7b2260b080c@nixpkgs.nixlore.dev>
In-Reply-To: <592379@nixpkgs.nixlore.dev>
References: <592379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592379/commits/a7b2260b080c41931ce81bd4c40d7f97e46f167b
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bump-jackson-core-in-source-2026.3.patch  |   10 +
 .../disable-sbom-generation-2026.3.patch      |   11 +
 .../patches/jps-bootstrap-2026.3.patch        |   36 +
 .../patches/jps-compilation-2026.3.patch      |   39 +
 .../patches/no-download-2026.3.patch          |  186 +
 .../editors/jetbrains/source/build.nix        |   65 +-
 .../in/intellij-idea-oss/maven_artefacts.json | 5753 +++++++++--------
 pkgs/by-name/in/intellij-idea-oss/package.nix |   82 +-
 .../in/intellij-idea-oss/source_args.json     |   19 +-
 9 files changed, 3358 insertions(+), 2843 deletions(-)
 create mode 100644 pkgs/applications/editors/jetbrains/patches/bump-jackson-core-in-source-2026.3.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/disable-sbom-generation-2026.3.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/jps-bootstrap-2026.3.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/jps-compilation-2026.3.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/no-download-2026.3.patch

[nixlore: this patch is 550568 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/jetbrains/patches/bump-jackson-core-in-source-2026.3.patch b/pkgs/applications/editors/jetbrains/patches/bump-jackson-core-in-source-2026.3.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/disable-sbom-generation-2026.3.patch b/pkgs/applications/editors/jetbrains/patches/disable-sbom-generation-2026.3.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/jps-bootstrap-2026.3.patch b/pkgs/applications/editors/jetbrains/patches/jps-bootstrap-2026.3.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/jps-compilation-2026.3.patch b/pkgs/applications/editors/jetbrains/patches/jps-compilation-2026.3.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/no-download-2026.3.patch b/pkgs/applications/editors/jetbrains/patches/no-download-2026.3.patch
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
diff --git a/pkgs/by-name/in/intellij-idea-oss/maven_artefacts.json b/pkgs/by-name/in/intellij-idea-oss/maven_artefacts.json
diff --git a/pkgs/by-name/in/intellij-idea-oss/package.nix b/pkgs/by-name/in/intellij-idea-oss/package.nix
diff --git a/pkgs/by-name/in/intellij-idea-oss/source_args.json b/pkgs/by-name/in/intellij-idea-oss/source_args.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/a7b2260b080c41931ce81bd4c40d7f97e46f167b.patch
