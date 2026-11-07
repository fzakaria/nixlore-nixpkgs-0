From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paxtest: update meta
Date: Sat, 07 Nov 2026 05:58:00 +0000
Message-ID: <584293.patch.adedf186cea5@nixpkgs.nixlore.dev>
In-Reply-To: <584293@nixpkgs.nixlore.dev>
References: <584293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584293/commits/adedf186cea55f97028bc48d42cc9f64a57c9c8c
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paxtest/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paxtest/package.nix b/pkgs/by-name/pa/paxtest/package.nix
index 59f22d78b047..6b642a814f57 100644
--- a/pkgs/by-name/pa/paxtest/package.nix
+++ b/pkgs/by-name/pa/paxtest/package.nix
@@ -38,10 +38,12 @@ stdenv.mkDerivation (finalAttrs: {
   installFlags = [ "DESTDIR=\"\"" ];
 
   meta = {
-    description = "Test various memory protection measures";
+    description = "Memory protection and randomization tests";
+    homepage = "https://github.com/opensrcsec/paxtest";
+    changelog = "https://github.com/opensrcsec/paxtest/blob/${finalAttrs.src.tag}/ChangeLog";
     mainProgram = "paxtest";
-    license = lib.licenses.gpl2Only;
+    license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ samirbgno ];
   };
 })
