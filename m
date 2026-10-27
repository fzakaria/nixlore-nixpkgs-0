From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remnote: 1.28.48 -> 1.28.55
Date: Tue, 27 Oct 2026 10:22:47 +0000
Message-ID: <579614.patch.cdbbd46eab26@nixpkgs.nixlore.dev>
In-Reply-To: <579614@nixpkgs.nixlore.dev>
References: <579614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579614/commits/cdbbd46eab26d8e20ce46d5f5b0b4a1b0714786c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remnote/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/remnote/package.nix b/pkgs/by-name/re/remnote/package.nix
index 7e2c664ff1d1..9c8fc8c2d503 100644
--- a/pkgs/by-name/re/remnote/package.nix
+++ b/pkgs/by-name/re/remnote/package.nix
@@ -8,11 +8,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "remnote";
-  version = "1.28.48";
+  version = "1.28.55";
 
   src = fetchurl {
     url = "https://download2.remnote.io/remnote-desktop2/RemNote-${finalAttrs.version}.AppImage";
-    hash = "sha256-6RZ8FMUxPd0++ec3QA7WO2ybMcmcCzeRVmJGTo0nlZk=";
+    hash = "sha256-JOYpDkroSIt5ixrqZiVEx8/F9Bf5MiZqGZekkQnooTU=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
