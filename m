From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fail2ban: add Deric-W to maintainers
Date: Sat, 17 Oct 2026 21:59:51 +0000
Message-ID: <575416.patch.cdb3f7bd9061@nixpkgs.nixlore.dev>
In-Reply-To: <575416@nixpkgs.nixlore.dev>
References: <575416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575416/commits/cdb3f7bd906193a0a9decdb635e0116589e05784
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 168a9c3adfc8cb0e77c29f991fce6e665ff5ee16)
---
 pkgs/by-name/fa/fail2ban/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fail2ban/package.nix b/pkgs/by-name/fa/fail2ban/package.nix
index 989edc8c7a3b..4c615a737eaf 100644
--- a/pkgs/by-name/fa/fail2ban/package.nix
+++ b/pkgs/by-name/fa/fail2ban/package.nix
@@ -110,6 +110,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     homepage = "https://www.fail2ban.org/";
     description = "Program that scans log files for repeated failing login attempts and bans IP addresses";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      Deric-W
+    ];
   };
 })
