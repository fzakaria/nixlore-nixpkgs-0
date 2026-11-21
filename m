From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meshcore: 2.3.17 -> 2.3.22
Date: Sat, 21 Nov 2026 00:13:30 +0000
Message-ID: <591088.patch.d7b508e07f4b@nixpkgs.nixlore.dev>
In-Reply-To: <591088@nixpkgs.nixlore.dev>
References: <591088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591088/commits/d7b508e07f4bfbdeff2f0f772861a13073ea0b82
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meshcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/meshcore/default.nix b/pkgs/development/python-modules/meshcore/default.nix
index 8282f5aa100b..a911175cfec7 100644
--- a/pkgs/development/python-modules/meshcore/default.nix
+++ b/pkgs/development/python-modules/meshcore/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "meshcore";
-  version = "2.3.17";
+  version = "2.3.22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "meshcore-dev";
     repo = "meshcore_py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Hhl012J64WCSs2/rVI6vNwwQwj/+j5wudtzhKml7bHg=";
+    hash = "sha256-jtnafKh5vJLPN51ygPNKIFioEEL5YLTIJpsBYiyn9Vg=";
   };
 
   build-system = [ hatchling ];
