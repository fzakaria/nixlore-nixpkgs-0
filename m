From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/52] ocrmypdf: switch to python3Packages set from python3.pkgs
Date: Mon, 27 Apr 2026 22:09:26 +0000
Message-ID: <514227.patch.44394349ad31@nixpkgs.nixlore.dev>
In-Reply-To: <514227@nixpkgs.nixlore.dev>
References: <514227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514227/commits/44394349ad310804ef3b8c35e0a993c4220e1461
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1818e65a1e7e..a09a6147a62c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1875,7 +1875,7 @@ with pkgs;
 
   nsz = with python3Packages; toPythonApplication nsz;
 
-  ocrmypdf = with python3.pkgs; toPythonApplication ocrmypdf;
+  ocrmypdf = with python3Packages; toPythonApplication ocrmypdf;
 
   online-judge-template-generator =
     python3Packages.callPackage ../tools/misc/online-judge-template-generator
