From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pivy: 0.6.10 -> 0.6.11
Date: Thu, 02 Apr 2026 15:50:31 +0000
Message-ID: <506047.patch.8d8e72c8a065@nixpkgs.nixlore.dev>
In-Reply-To: <506047@nixpkgs.nixlore.dev>
References: <506047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506047/commits/8d8e72c8a065a19c09ebf6aaf19aa04f2adde8f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pivy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pivy/default.nix b/pkgs/development/python-modules/pivy/default.nix
index b9d19289f13a..530726004d6d 100644
--- a/pkgs/development/python-modules/pivy/default.nix
+++ b/pkgs/development/python-modules/pivy/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pivy";
-  version = "0.6.10";
+  version = "0.6.11";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "coin3d";
     repo = "pivy";
     tag = version;
-    hash = "sha256-DRA4NTAHg2iB/D1CU9pJEpsZwX9GW3X5gpxbIwP54Ko=";
+    hash = "sha256-jBc7+hoG1x7KDYPbexPRwnll9qz4qA3Y1w7A7DuES2Y=";
   };
 
   nativeBuildInputs = [
