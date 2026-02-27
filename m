From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vicinae: 0.19.9 -> 0.20.2
Date: Fri, 27 Feb 2026 06:23:21 +0000
Message-ID: <494609.patch.f49857c32321@nixpkgs.nixlore.dev>
In-Reply-To: <494609@nixpkgs.nixlore.dev>
References: <494609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494609/commits/f49857c323216b0ef9f64255e8ec77e815f1f9a3
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release announcement v0.20.0: https://github.com/vicinaehq/vicinae/releases/tag/v0.20.0
Release announcement v0.20.1: https://github.com/vicinaehq/vicinae/releases/tag/v0.20.1
Release announcement v0.20.2: https://github.com/vicinaehq/vicinae/releases/tag/v0.20.2
Diff: https://github.com/vicinaehq/vicinae/compare/v0.19.9...v0.20.2
---
 doc/release-notes/rl-2605.section.md | 2 +-
 pkgs/by-name/vi/vicinae/package.nix  | 5 +++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index d84a0645a234..3ba34c400cf3 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -111,7 +111,7 @@
 
 - `python3Packages.gradio` has been updated to version 6. See upstream's migration guide at https://www.gradio.app/main/guides/gradio-6-migration-guide.
 
-- `vicinae` has been updated to v0.17. Version 0.17 contains a complete overhaul of the configuration system. For update instructions, see the [release notes for v0.17.0](https://github.com/vicinaehq/vicinae/releases/tag/v0.17.0) and the [upstream configuration documentation](https://docs.vicinae.com/config).
+- `vicinae` has been updated to v0.20. This includes, among several other breaking changes, a complete overhaul of the configuration system. For update instructions, see the [upstream configuration documentation](https://docs.vicinae.com/config#migration-from-v0-16-x-to-v0-17-x).
 
 - All Log4Shell vulnerability scanners were removed, as they were all unmaintained upstream and are no longer relevant given that the vulnerability has been fixed upstream for several years.
 
diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index 9bd21af93f94..9e5e9f22a94e 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -22,13 +22,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vicinae";
-  version = "0.19.9";
+  version = "0.20.2";
 
   src = fetchFromGitHub {
     owner = "vicinaehq";
     repo = "vicinae";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-y4Z5QknWJ18jU8BiZlYvmhhSB0h3A2ZL7hMjQdgGdgk=";
+    hash = "sha256-mUHV5wFbtNt00XnghklltvJ/LRi+17fluGuFebQ0HEw=";
   };
 
   apiDeps = fetchNpmDeps {
@@ -70,6 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     glaze
     kdePackages.layer-shell-qt
     kdePackages.qtkeychain
+    kdePackages.syntax-highlighting
     libqalculate
     minizip
     nodejs
