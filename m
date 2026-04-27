From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/52] msoffcrypto-tool: switch to python3Packages set from python3.pkgs
Date: Mon, 27 Apr 2026 22:09:47 +0000
Message-ID: <514227.patch.c2cc1517aff7@nixpkgs.nixlore.dev>
In-Reply-To: <514227@nixpkgs.nixlore.dev>
References: <514227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514227/commits/c2cc1517aff7d1f835fc59c5eb157c2710412189
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c27e81813e39..7543740157c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6852,7 +6852,7 @@ with pkgs;
 
   mpeg2dec = libmpeg2;
 
-  msoffcrypto-tool = with python3.pkgs; toPythonApplication msoffcrypto-tool;
+  msoffcrypto-tool = with python3Packages; toPythonApplication msoffcrypto-tool;
 
   mpich = callPackage ../development/libraries/mpich {
     automake = automake116x;
