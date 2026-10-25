From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyturbojpeg: 2.5.0 -> 2.6.1
Date: Sun, 25 Oct 2026 15:55:16 +0000
Message-ID: <578864.patch.0e50172c2ebc@nixpkgs.nixlore.dev>
In-Reply-To: <578864@nixpkgs.nixlore.dev>
References: <578864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578864/commits/0e50172c2ebc29980f142f23f52d7cdf9d386ea5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lilohuang/PyTurboJPEG/compare/v2.5.0...v2.6.1

Changelog: https://github.com/lilohuang/PyTurboJPEG/releases/tag/v2.6.1
---
 pkgs/development/python-modules/pyturbojpeg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyturbojpeg/default.nix b/pkgs/development/python-modules/pyturbojpeg/default.nix
index eefb5318b3e0..af9743518486 100644
--- a/pkgs/development/python-modules/pyturbojpeg/default.nix
+++ b/pkgs/development/python-modules/pyturbojpeg/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyturbojpeg";
-  version = "2.5.0";
+  version = "2.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lilohuang";
     repo = "PyTurboJPEG";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sZB0BzgrA0I3GHtu5Z6cWpMQcE5Lqkvwix0ztbrWj3g=";
+    hash = "sha256-sqpDik2AoGQ7StjoAS5Z2/LzQarWrId5FHaUhVpoqtw=";
   };
 
   patches = [
