From: "Robert Sliwinski" <r@sliwi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scap-security-guide: Add robsliwi as maintainer
Date: Wed, 22 Jul 2026 20:14:59 +0000
Message-ID: <544670.patch.f327ca5d64ca@nixpkgs.nixlore.dev>
In-Reply-To: <544670@nixpkgs.nixlore.dev>
References: <544670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544670/commits/f327ca5d64caf2f41380b6767ddac3ee762c6080
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scap-security-guide/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scap-security-guide/package.nix b/pkgs/by-name/sc/scap-security-guide/package.nix
index c188221bc16e..c3e3fa5671fe 100644
--- a/pkgs/by-name/sc/scap-security-guide/package.nix
+++ b/pkgs/by-name/sc/scap-security-guide/package.nix
@@ -78,7 +78,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Security automation content in SCAP, Bash, Ansible, and other formats";
     homepage = "https://github.com/ComplianceAsCode/content";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = with lib.maintainers; [
+      robsliwi
+      tochiaha
+    ];
     platforms = lib.platforms.all;
   };
 })
