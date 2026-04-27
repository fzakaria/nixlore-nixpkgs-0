From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/52] dot2tex: switch to python3Packages set from python3.pkgs
Date: Mon, 27 Apr 2026 22:09:43 +0000
Message-ID: <514227.patch.f4d8b6fe6f5d@nixpkgs.nixlore.dev>
In-Reply-To: <514227@nixpkgs.nixlore.dev>
References: <514227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514227/commits/f4d8b6fe6f5d1771e899c59ff960633554bccb37
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7da61d7e27ed..0149ca1211ca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5607,7 +5607,7 @@ with pkgs;
 
   doit = with python3Packages; toPythonApplication doit;
 
-  dot2tex = with python3.pkgs; toPythonApplication dot2tex;
+  dot2tex = with python3Packages; toPythonApplication dot2tex;
 
   doxygen_gui = lowPrio (doxygen.override { withGui = true; });
 
