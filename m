From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.philipstv: 3.0.2 -> 3.1.0
Date: Tue, 14 Apr 2026 00:38:44 +0000
Message-ID: <509781.patch.8b096bc0a02c@nixpkgs.nixlore.dev>
In-Reply-To: <509781@nixpkgs.nixlore.dev>
References: <509781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509781/commits/8b096bc0a02c29a8f0815b16a739a4b5c9581786
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/philipstv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/philipstv/default.nix b/pkgs/development/python-modules/philipstv/default.nix
index 6e4e0177cf9a..9a99a9062af7 100644
--- a/pkgs/development/python-modules/philipstv/default.nix
+++ b/pkgs/development/python-modules/philipstv/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "philipstv";
-  version = "3.0.2";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bcyran";
     repo = "philipstv";
     tag = version;
-    hash = "sha256-UJYxQ3R1bEoNkhm5FiFqQC4PbeEqsBKZYdqv5i5H7rg=";
+    hash = "sha256-AShWm9dsA9+HKuvQ7JzFjN9sn5V13MDyoxtufST4hJA=";
   };
 
   build-system = [
