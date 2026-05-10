From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dacite: 1.9.2 -> 1.9.2-fix
Date: Sun, 10 May 2026 15:39:48 +0000
Message-ID: <518730.patch.629f47516a7c@nixpkgs.nixlore.dev>
In-Reply-To: <518730@nixpkgs.nixlore.dev>
References: <518730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518730/commits/629f47516a7c0dc5d492ca7467dc87d0b80ea3a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dacite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dacite/default.nix b/pkgs/development/python-modules/dacite/default.nix
index ed4bc835a634..f1fb196829c3 100644
--- a/pkgs/development/python-modules/dacite/default.nix
+++ b/pkgs/development/python-modules/dacite/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "dacite";
-  version = "1.9.2";
+  version = "1.9.2-fix";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "konradhalas";
     repo = "dacite";
     tag = "v${version}";
-    hash = "sha256-mAPqWvBpkTbtzHpwtCSDXMNkoc8/hbRH3OIEeK2yStU=";
+    hash = "sha256-n5fD0s3Zp77U8fYW5p6tmB9VS65eimnG9gMM/71LU3c=";
   };
 
   postPatch = ''
