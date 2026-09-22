From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pandora-launcher-unwrapped: 5.3.0 -> 5.3.1
Date: Tue, 22 Sep 2026 13:55:41 +0000
Message-ID: <565858.patch.cc428b356a8b@nixpkgs.nixlore.dev>
In-Reply-To: <565858@nixpkgs.nixlore.dev>
References: <565858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565858/commits/cc428b356a8bdd71334aead09babe8fbd30398f5
X-GitHub-Login: MythbladeStudios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b49a996c0aa4a1334628b8230b079094aa7c608f)
---
 pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
index dac281a071fe..06a0a387aac9 100644
--- a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
@@ -29,7 +29,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pandora-launcher-unwrapped";
-  version = "5.3.0";
+  version = "5.3.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -38,7 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Moulberry";
     repo = "PandoraLauncher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-L8rUjbCrAV6D0HIKUzONYS9kY5rz2JLNzXg50u4GPJQ=";
+    hash = "sha256-KjCpHg5n7VWN4OWt6IdxYUCaqC9auMbvolwIGSQ/BVs=";
   };
 
   # Currently the client id is hardcoded and must be patched like this.
