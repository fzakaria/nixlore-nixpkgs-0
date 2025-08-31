From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.albucore: 0.0.24 -> 0.37
Date: Sun, 31 Aug 2025 11:29:21 +0000
Message-ID: <438866.patch.a14be42feb99@nixpkgs.nixlore.dev>
In-Reply-To: <438866@nixpkgs.nixlore.dev>
References: <438866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438866/commits/a14be42feb99cb39d0ee2b2ffe2f8d9734e14f9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/albucore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/albucore/default.nix b/pkgs/development/python-modules/albucore/default.nix
index f1b98394fb77..1f3596fecf63 100644
--- a/pkgs/development/python-modules/albucore/default.nix
+++ b/pkgs/development/python-modules/albucore/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "albucore";
-  version = "0.0.24";
+  version = "0.37";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "albumentations-team";
     repo = "albucore";
     tag = version;
-    hash = "sha256-frVMPW3au/6vPRY89GIt7chCPkUMl13DpPqCPqIjz/o=";
+    hash = "sha256-flzkABVROXXuf7iC1qeDi0HOJJgcrVevFXlifOh4gLQ=";
   };
 
   pythonRelaxDeps = [ "opencv-python" ];
