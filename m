From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.environ-config: 24.1.0 -> 26.1.0
Date: Thu, 30 Jul 2026 16:50:30 +0000
Message-ID: <547454.patch.c55edd53fb8b@nixpkgs.nixlore.dev>
In-Reply-To: <547454@nixpkgs.nixlore.dev>
References: <547454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547454/commits/c55edd53fb8bb13b3f166e021ed1a3cf341e350f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/environ-config/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/environ-config/default.nix b/pkgs/development/python-modules/environ-config/default.nix
index 06e82efea86c..ff5975aba463 100644
--- a/pkgs/development/python-modules/environ-config/default.nix
+++ b/pkgs/development/python-modules/environ-config/default.nix
@@ -12,14 +12,14 @@
 }:
 buildPythonPackage rec {
   pname = "environ-config";
-  version = "24.1.0";
+  version = "26.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "environ-config";
     owner = "hynek";
     tag = version;
-    hash = "sha256-XiJNLQgKhf9hXQfIMsfiEaHx7IHaExhphpYfOBgIT+s=";
+    hash = "sha256-baj61mS4rSLMngrAdmSwupN/2ewo/GDwbZqFTr8fVuE=";
   };
 
   build-system = [
