From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] hmcl: 3.17.2 -> 3.17.3
Date: Sun, 06 Dec 2026 01:23:16 +0000
Message-ID: <598159.patch.d59d1b130272@nixpkgs.nixlore.dev>
In-Reply-To: <598159@nixpkgs.nixlore.dev>
References: <598159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598159/commits/d59d1b130272f3a039b3c2e3de30de57da63e0f2
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://docs.hmcl.net/changelog/stable.html
(cherry picked from commit 85d3d08091edb41bf6189d26935379921a9c2092)
---
 pkgs/by-name/hm/hmcl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
index b0d60ca54d7d..d746b0c5f03d 100644
--- a/pkgs/by-name/hm/hmcl/package.nix
+++ b/pkgs/by-name/hm/hmcl/package.nix
@@ -51,13 +51,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hmcl";
-  version = "3.17.2";
+  version = "3.17.3";
 
   src = fetchurl {
     # HMCL has built-in keys, such as the Microsoft OAuth secret and the CurseForge API key.
     # See https://github.com/HMCL-dev/HMCL/blob/refs/tags/release-3.6.12/.github/workflows/gradle.yml#L26-L28
     url = "https://github.com/HMCL-dev/HMCL/releases/download/v${finalAttrs.version}/HMCL-${finalAttrs.version}.jar";
-    hash = "sha256-APei1ZygYHnAr7RMu0a0l3XZziVfoh+aHm6jvecwHik=";
+    hash = "sha256-gbvLYAT3UcE5z/vvDrPWQfXoK0xAKwfaPrPoBvvliko=";
   };
 
   # - HMCL prompts users to download prebuilt Terracotta binary for
