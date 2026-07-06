From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rassumfrassum: 0.3.3 -> 0.3.4
Date: Mon, 06 Jul 2026 09:38:18 +0000
Message-ID: <538922.patch.555b511f3e17@nixpkgs.nixlore.dev>
In-Reply-To: <538922@nixpkgs.nixlore.dev>
References: <538922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538922/commits/555b511f3e173845d553162bef35bac72af4c4d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rassumfrassum/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rassumfrassum/package.nix b/pkgs/by-name/ra/rassumfrassum/package.nix
index 888e4271c98b..88a5fa2ecc66 100644
--- a/pkgs/by-name/ra/rassumfrassum/package.nix
+++ b/pkgs/by-name/ra/rassumfrassum/package.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  version = "0.3.3";
+  version = "0.3.4";
 in
 python3Packages.buildPythonApplication {
   pname = "rassumfrassum";
@@ -20,7 +20,7 @@ python3Packages.buildPythonApplication {
     owner = "joaotavora";
     repo = "rassumfrassum";
     tag = "v${version}";
-    hash = "sha256-3Hcews5f7o45GUmFdpLwkAHf0bthC1tUikkxau952Ec=";
+    hash = "sha256-q8Pv+E+UejK3z5xCw44Gji2xJ01uIo18qS5LHpLc5HE=";
   };
 
   postPatch = ''
