From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-hcl2: 7.3.1 -> 8.2.0
Date: Wed, 08 Apr 2026 14:16:21 +0000
Message-ID: <507956.patch.7217f640004a@nixpkgs.nixlore.dev>
In-Reply-To: <507956@nixpkgs.nixlore.dev>
References: <507956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507956/commits/7217f640004ab05d32039d4e1955424aec4fe7db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-hcl2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-hcl2/default.nix b/pkgs/development/python-modules/python-hcl2/default.nix
index 45366f2811a3..bc99616ff9ed 100644
--- a/pkgs/development/python-modules/python-hcl2/default.nix
+++ b/pkgs/development/python-modules/python-hcl2/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "python-hcl2";
-  version = "7.3.1";
+  version = "8.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "amplify-education";
     repo = "python-hcl2";
     tag = "v${version}";
-    hash = "sha256-aHaDZvgpiINUEdSYlUVwa0l80mujb9F04eboAdiuzDc=";
+    hash = "sha256-GR1X5VeOL4cyDQCxZUabnK6t43TM13WmbsgSBGWrKRs=";
   };
 
   build-system = [
