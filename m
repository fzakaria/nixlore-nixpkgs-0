From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/52] translatepy: switch to python3Packages set from python3.pkgs
Date: Mon, 27 Apr 2026 22:09:39 +0000
Message-ID: <514227.patch.be6a6826311a@nixpkgs.nixlore.dev>
In-Reply-To: <514227@nixpkgs.nixlore.dev>
References: <514227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514227/commits/be6a6826311a3416abfb203971f64d8e6b3d27c4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bad7b443d0fb..2d62e4301ead 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3393,7 +3393,7 @@ with pkgs;
 
   translatelocally-models = recurseIntoAttrs (callPackages ../misc/translatelocally-models { });
 
-  translatepy = with python3.pkgs; toPythonApplication translatepy;
+  translatepy = with python3Packages; toPythonApplication translatepy;
 
   trytond = with python3Packages; toPythonApplication trytond;
 
