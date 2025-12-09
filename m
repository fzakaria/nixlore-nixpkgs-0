From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioonkyo: 0.3.0 -> 0.4.0
Date: Tue, 09 Dec 2025 07:42:07 +0000
Message-ID: <469220.patch.933a3cc9ceaa@nixpkgs.nixlore.dev>
In-Reply-To: <469220@nixpkgs.nixlore.dev>
References: <469220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469220/commits/933a3cc9ceaaf422274345579bf839f7d1a5ee09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioonkyo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioonkyo/default.nix b/pkgs/development/python-modules/aioonkyo/default.nix
index a19c17d9d008..577401cb3c67 100644
--- a/pkgs/development/python-modules/aioonkyo/default.nix
+++ b/pkgs/development/python-modules/aioonkyo/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "aioonkyo";
-  version = "0.3.0";
+  version = "0.4.0";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "arturpragacz";
     repo = "aioonkyo";
     tag = version;
-    hash = "sha256-xGSvwfCwWfWHZTl4+Uf+vgI5JkjeO5affbURqpLsCuk=";
+    hash = "sha256-hLtyQWChWBddefDUT/+7e/w6i/DPEm/zw+EqOPgGsUI=";
   };
 
   build-system = [ hatchling ];
