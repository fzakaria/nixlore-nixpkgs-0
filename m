From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qmake2cmake: 1.0.6 -> 1.0.7
Date: Mon, 22 Sep 2025 21:48:20 +0000
Message-ID: <445346.patch.05f0a6e9be6f@nixpkgs.nixlore.dev>
In-Reply-To: <445346@nixpkgs.nixlore.dev>
References: <445346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445346/commits/05f0a6e9be6f84a81901b753764d10d597723196
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/qmake2cmake/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/qmake2cmake/default.nix b/pkgs/tools/misc/qmake2cmake/default.nix
index 1d2e6c49d487..aaac7c0dff25 100644
--- a/pkgs/tools/misc/qmake2cmake/default.nix
+++ b/pkgs/tools/misc/qmake2cmake/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "qmake2cmake";
-  version = "1.0.6";
+  version = "1.0.7";
   format = "setuptools";
 
   src = fetchgit {
     url = "https://codereview.qt-project.org/qt/qmake2cmake";
-    rev = "v${version}";
-    hash = "sha256-M5XVQ8MXo2Yxg5eZCho2YAGFtB0h++mEAg8NcQVuP/w=";
+    tag = "v${version}";
+    hash = "sha256-Y1HU4bNZY0b1C8HIX43AR24zoIyTEgkVXpnweEBlOYk=";
   };
 
   patches = [
