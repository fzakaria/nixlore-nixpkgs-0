From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yalexs-ble: 4.0.5 -> 7.2.2
Date: Wed, 21 Oct 2026 02:55:29 +0000
Message-ID: <576655.patch.9c5f68e4afa4@nixpkgs.nixlore.dev>
In-Reply-To: <576655@nixpkgs.nixlore.dev>
References: <576655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576655/commits/9c5f68e4afa48957470be32ec3426b595026fe95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yalexs-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yalexs-ble/default.nix b/pkgs/development/python-modules/yalexs-ble/default.nix
index 83371675f093..9f50c4f71857 100644
--- a/pkgs/development/python-modules/yalexs-ble/default.nix
+++ b/pkgs/development/python-modules/yalexs-ble/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "yalexs-ble";
-  version = "4.0.5";
+  version = "7.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Yale-Libs";
     repo = "yalexs-ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-osvdWeYP/hp21C4Xtv0eBV+fMAg4mQ2JeFUa3NtT1IQ=";
+    hash = "sha256-4Aroqyg/2OcfJu8iI8UAVcoBIGDljW6/Obv9r9SrdFY=";
   };
 
   build-system = [ poetry-core ];
