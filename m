From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] elfutils: add philiptaron to maintainers
Date: Sun, 06 Sep 2026 01:27:21 +0000
Message-ID: <560379.patch.b15a2e8a2e53@nixpkgs.nixlore.dev>
In-Reply-To: <560379@nixpkgs.nixlore.dev>
References: <560379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560379/commits/b15a2e8a2e53f0a7e15f9a551eb080c9e038c1d2
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elfutils/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/elfutils/package.nix b/pkgs/by-name/el/elfutils/package.nix
index 9376fe1dd98e..5dcad764a54c 100644
--- a/pkgs/by-name/el/elfutils/package.nix
+++ b/pkgs/by-name/el/elfutils/package.nix
@@ -156,7 +156,10 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl3Plus
       gpl3Plus
     ];
-    maintainers = with lib.maintainers; [ r-burns ];
+    maintainers = with lib.maintainers; [
+      philiptaron
+      r-burns
+    ];
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "elfutils_project" finalAttrs.version;
   };
 })
