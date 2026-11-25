From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.click-option-group: 0.5.9 -> 0.5.10
Date: Wed, 25 Nov 2026 10:06:39 +0000
Message-ID: <592967.patch.761a4f1344d7@nixpkgs.nixlore.dev>
In-Reply-To: <592967@nixpkgs.nixlore.dev>
References: <592967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592967/commits/761a4f1344d7b3c1b7359ebfd39444b2e71fdb2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/click-option-group/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/click-option-group/default.nix b/pkgs/development/python-modules/click-option-group/default.nix
index 6e6945989486..23a03255f6d1 100644
--- a/pkgs/development/python-modules/click-option-group/default.nix
+++ b/pkgs/development/python-modules/click-option-group/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "click-option-group";
-  version = "0.5.9";
+  version = "0.5.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "click-contrib";
     repo = "click-option-group";
     tag = "v${version}";
-    hash = "sha256-ASzX80aZB3SQqz8AgDTJTE1jgY+MgA0P5yTW9m6+Ovk=";
+    hash = "sha256-NfKQNF1YMz5YeEB8ypgscq7LLAc6LgCZ4PLe8EGOfZI=";
   };
 
   build-system = [
