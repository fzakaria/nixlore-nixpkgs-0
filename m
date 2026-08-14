From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.idea-oss: 2025.3.4 -> 2026.2.1
Date: Fri, 14 Aug 2026 10:18:11 +0000
Message-ID: <552610.patch.38a79b47ff45@nixpkgs.nixlore.dev>
In-Reply-To: <552610@nixpkgs.nixlore.dev>
References: <552610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552610/commits/38a79b47ff45e90e63e3f644d438da275ce59cab
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://blog.jetbrains.com/idea/2026/08/intellij-idea-2026-2-1/

The 2026.2 source tree needs JBR 25 and kotlin-dist-for-ide 2.4.20-ij262-34 to compile; this also clears the NIXPKGS-2026-2269 note that applied to the 2025.3 snapshot.

- Fix LocalChangesViewProxy ClassCastException in commit workflow
- Set wmClass to jetbrains-idea to fix generic dock icon (fixes #513296)
- Rebase onto by-name structure resolving merge conflicts
---
 .../patches/jps-bootstrap-2026.2.patch        |   37 +
 .../patches/no-download-2026.2.patch          |  366 ++
 .../editors/jetbrains/source/build.nix        |   43 +-
 .../jetbrains/source/fix-kotlin-compile.sh    |  240 +
 .../in/intellij-idea-oss/maven_artefacts.json | 4352 +++++++++--------
 pkgs/by-name/in/intellij-idea-oss/package.nix |   68 +-
 .../in/intellij-idea-oss/source_args.json     |   14 +-
 7 files changed, 3186 insertions(+), 1934 deletions(-)
 create mode 100644 pkgs/applications/editors/jetbrains/patches/jps-bootstrap-2026.2.patch
 create mode 100644 pkgs/applications/editors/jetbrains/patches/no-download-2026.2.patch
 create mode 100644 pkgs/applications/editors/jetbrains/source/fix-kotlin-compile.sh

[nixlore: this patch is 462849 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/jetbrains/patches/jps-bootstrap-2026.2.patch b/pkgs/applications/editors/jetbrains/patches/jps-bootstrap-2026.2.patch
diff --git a/pkgs/applications/editors/jetbrains/patches/no-download-2026.2.patch b/pkgs/applications/editors/jetbrains/patches/no-download-2026.2.patch
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
diff --git a/pkgs/applications/editors/jetbrains/source/fix-kotlin-compile.sh b/pkgs/applications/editors/jetbrains/source/fix-kotlin-compile.sh
diff --git a/pkgs/by-name/in/intellij-idea-oss/maven_artefacts.json b/pkgs/by-name/in/intellij-idea-oss/maven_artefacts.json
diff --git a/pkgs/by-name/in/intellij-idea-oss/package.nix b/pkgs/by-name/in/intellij-idea-oss/package.nix
diff --git a/pkgs/by-name/in/intellij-idea-oss/source_args.json b/pkgs/by-name/in/intellij-idea-oss/source_args.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/38a79b47ff45e90e63e3f644d438da275ce59cab.patch
