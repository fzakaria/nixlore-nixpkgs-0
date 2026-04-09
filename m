From: "chris" <christo1771@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tableplus: 0.1.284 -> 0.1.296
Date: Thu, 09 Apr 2026 15:58:20 +0000
Message-ID: <508352.patch.5bf68e9f7e45@nixpkgs.nixlore.dev>
In-Reply-To: <508352@nixpkgs.nixlore.dev>
References: <508352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508352/commits/5bf68e9f7e458165cfcd029e9dde1f79b67a6ce6
X-GitHub-Login: f8thl3ss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tableplus/linux.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tableplus/linux.nix b/pkgs/by-name/ta/tableplus/linux.nix
index 7835f46faabd..6a2efa8f7bba 100644
--- a/pkgs/by-name/ta/tableplus/linux.nix
+++ b/pkgs/by-name/ta/tableplus/linux.nix
@@ -22,11 +22,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tableplus";
-  version = "0.1.284";
+  version = "0.1.296";
 
   src = fetchurl {
     url = "https://web.archive.org/web/20251230232124/https://deb.tableplus.com/debian/22/pool/main/t/tableplus/tableplus_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-TrYRRpjSVRD721XEd0gwGPv4RNq/uwaswPW2J8oVjXQ=";
+    hash = "sha256-BJ+S2cBRZtehDU5DOzNEVGzhMoF4jvsNSwntoa5bnlc=";
   };
 
   nativeBuildInputs = [
