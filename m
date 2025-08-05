From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.systemdunitparser: 0.3 -> 0.4
Date: Tue, 05 Aug 2025 00:02:05 +0000
Message-ID: <431060.patch.a57c4f98689a@nixpkgs.nixlore.dev>
In-Reply-To: <431060@nixpkgs.nixlore.dev>
References: <431060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431060/commits/a57c4f98689a6407fd9e3b772154783beea99337
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/systemdunitparser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/systemdunitparser/default.nix b/pkgs/development/python-modules/systemdunitparser/default.nix
index 0b3431c06680..c0809bcdd026 100644
--- a/pkgs/development/python-modules/systemdunitparser/default.nix
+++ b/pkgs/development/python-modules/systemdunitparser/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "systemdunitparser";
-  version = "0.3";
+  version = "0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sgallagher";
     repo = "systemdunitparser";
     rev = version;
-    hash = "sha256-lcvXEieaifPUDhLdaz2FXaNdbw7wKR+x/kC+MMDT0tE=";
+    hash = "sha256-BlOj1rvRfh0SQ7io2N8MsMvAtWvXk0V6hYzlOSrr7hU=";
   };
 
   build-system = [
