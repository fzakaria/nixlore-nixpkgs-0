From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.leanblueprint: 0.0.10 -> 0.0.18
Date: Sun, 31 Aug 2025 15:04:01 +0000
Message-ID: <438939.patch.a527d65ce840@nixpkgs.nixlore.dev>
In-Reply-To: <438939@nixpkgs.nixlore.dev>
References: <438939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438939/commits/a527d65ce84046e99f30a87d16ec4a5be4b31fd2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/leanblueprint/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/leanblueprint/default.nix b/pkgs/development/python-modules/leanblueprint/default.nix
index 20a8a51b0a7d..453014432ee7 100644
--- a/pkgs/development/python-modules/leanblueprint/default.nix
+++ b/pkgs/development/python-modules/leanblueprint/default.nix
@@ -19,14 +19,14 @@
 }:
 buildPythonPackage {
   pname = "leanblueprint";
-  version = "0.0.10";
+  version = "0.0.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "leanblueprint";
     owner = "PatrickMassot";
-    rev = "v0.0.10";
-    hash = "sha256-CUYdxEXgTf2vKDiOoeW4RV6tQ6prFhA4qMc0olZtZBM=";
+    rev = "v0.0.18";
+    hash = "sha256-kikeLc0huJHe4Fq207U8sdRrH26bzpo+IVKjsLnrWgY=";
   };
 
   build-system = [ setuptools ];
