From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.polyline: 2.0.4 -> 2.0.5
Date: Tue, 17 Nov 2026 13:51:47 +0000
Message-ID: <589520.patch.7658e357858b@nixpkgs.nixlore.dev>
In-Reply-To: <589520@nixpkgs.nixlore.dev>
References: <589520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589520/commits/7658e357858b98e631aa013e5cfbc53ec279b3ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/polyline/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/polyline/default.nix b/pkgs/development/python-modules/polyline/default.nix
index bb3b7a4a73a9..cc8e2a34c896 100644
--- a/pkgs/development/python-modules/polyline/default.nix
+++ b/pkgs/development/python-modules/polyline/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "polyline";
-  version = "2.0.4";
+  version = "2.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frederickjansen";
     repo = "polyline";
     tag = "v${version}";
-    hash = "sha256-PaQLHz256ZZ+0PdSSeGM+rjubSnT4fQfpD1Uj3JfBt8=";
+    hash = "sha256-QlcciTwMBMupGQ37ibyGHJmXGJhFV+OtzsRhf/UdM58=";
   };
 
   nativeBuildInputs = [
