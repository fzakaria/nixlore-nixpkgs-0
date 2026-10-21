From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ds4u: 0.1.1 -> 0.1.3
Date: Wed, 21 Oct 2026 16:08:27 +0000
Message-ID: <576902.patch.fab64789d241@nixpkgs.nixlore.dev>
In-Reply-To: <576902@nixpkgs.nixlore.dev>
References: <576902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576902/commits/fab64789d241998cbd1198223318e66295e4568e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.yokai.digital/deadYokai/ds4u/compare/v0.1.1...v0.1.3

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ds/ds4u/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ds/ds4u/package.nix b/pkgs/by-name/ds/ds4u/package.nix
index 62d998e51f25..c59c825701a5 100644
--- a/pkgs/by-name/ds/ds4u/package.nix
+++ b/pkgs/by-name/ds/ds4u/package.nix
@@ -23,7 +23,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ds4u";
-  version = "0.1.1";
+  version = "0.1.3";
   __structuredAttrs = true;
 
   src = fetchFromGitea {
@@ -31,10 +31,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "deadYokai";
     repo = "ds4u";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-q8NbpFbrYMtE56CnnjScbMewHCTxaxMih8/I9dspb+o=";
+    hash = "sha256-rft8aajPprTgktACKzIDrl4AIn7i010ymNuleDfhX7Y=";
   };
 
-  cargoHash = "sha256-KjNHX3S+XFUsngX8Od3HtI0IvpAyMp5TB6TVkCkl8Gc=";
+  cargoHash = "sha256-rECEkUGpH3eK/P5oWwb7O1EfI5aZvmxgaZkQ86ut0Nc=";
 
   nativeBuildInputs = [
     pkg-config
