From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylibjpeg-libjpeg: 2.4.0 -> 2.5.0
Date: Sat, 31 Oct 2026 22:15:20 +0000
Message-ID: <581561.patch.f8aea6464aca@nixpkgs.nixlore.dev>
In-Reply-To: <581561@nixpkgs.nixlore.dev>
References: <581561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581561/commits/f8aea6464aca53d37f3779e6dd019418183f4f75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylibjpeg-libjpeg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylibjpeg-libjpeg/default.nix b/pkgs/development/python-modules/pylibjpeg-libjpeg/default.nix
index f67253534b13..a90357f248a9 100644
--- a/pkgs/development/python-modules/pylibjpeg-libjpeg/default.nix
+++ b/pkgs/development/python-modules/pylibjpeg-libjpeg/default.nix
@@ -16,14 +16,14 @@
 let
   self = buildPythonPackage {
     pname = "pylibjpeg-libjpeg";
-    version = "2.4.0";
+    version = "2.5.0";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "pydicom";
       repo = "pylibjpeg-libjpeg";
       tag = "v${self.version}";
-      hash = "sha256-e25xCw3KUrZmWSDUQI507n7kybuK0R+xPbJWzzEhZtQ=";
+      hash = "sha256-squBHA/tK06NcIBkiStDqyyGr73uUiID8iAtyIfw1IA=";
     };
 
     postPatch = ''
