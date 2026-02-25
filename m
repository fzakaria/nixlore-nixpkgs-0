From: "Quinn Unger" <quinn.unger@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.edalize: 0.6.1 -> 0.6.4 https://github.com/olofk/edalize/releases/tag/v0.6.4
Date: Wed, 25 Feb 2026 17:20:24 +0000
Message-ID: <494093.patch.3e7d9c0aa3b4@nixpkgs.nixlore.dev>
In-Reply-To: <494093@nixpkgs.nixlore.dev>
References: <494093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494093/commits/3e7d9c0aa3b4e7f46a4e2cb3f3485c16237653e4
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/edalize/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/edalize/default.nix b/pkgs/development/python-modules/edalize/default.nix
index 155e90561207..0e3babdbb30a 100644
--- a/pkgs/development/python-modules/edalize/default.nix
+++ b/pkgs/development/python-modules/edalize/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "edalize";
-  version = "0.6.1";
+  version = "0.6.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "olofk";
     repo = "edalize";
     tag = "v${version}";
-    hash = "sha256-5c3Szq0tXQdlyzFTFCla44qB/O6RK8vezVOaFOv8sw4=";
+    hash = "sha256-kcv/n0anQN/7v1KCRtrP91u2nFAJ55E1OxuPwxaHfGA=";
   };
 
   postPatch = ''
@@ -102,6 +102,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/olofk/edalize";
     changelog = "https://github.com/olofk/edalize/releases/tag/${src.tag}";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ astro ];
+    maintainers = with lib.maintainers; [
+      astro
+      Mop-u
+    ];
   };
 }
