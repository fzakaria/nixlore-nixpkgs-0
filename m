From: =?utf-8?q?Aaron_W=C3=BCrth?= <aaron.wuerth@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fileseq: 3.4.1 -> 3.5.0
Date: Wed, 18 Nov 2026 08:29:13 +0000
Message-ID: <589813.patch.ef6b790cbb52@nixpkgs.nixlore.dev>
In-Reply-To: <589813@nixpkgs.nixlore.dev>
References: <589813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589813/commits/ef6b790cbb5295e7b25edbc9d04aa3454a781c46
X-GitHub-Login: aaronwuerth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fileseq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fileseq/default.nix b/pkgs/development/python-modules/fileseq/default.nix
index 7c0c1d58116e..487af1a3d5e7 100644
--- a/pkgs/development/python-modules/fileseq/default.nix
+++ b/pkgs/development/python-modules/fileseq/default.nix
@@ -12,14 +12,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "fileseq";
-  version = "3.4.1";
+  version = "3.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "justinfx";
     repo = "fileseq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dAyN5agv2ON6TkiD4Llth2aYFS9IubOIa49cRJOKKno=";
+    hash = "sha256-BO/2VwItRuef0wJNqU+q91JxgNMbZiiCW89XYoKmuHo=";
   };
 
   build-system = [
