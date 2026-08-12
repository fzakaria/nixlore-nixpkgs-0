From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uhashring: 2.4 -> 2.5
Date: Wed, 12 Aug 2026 04:07:11 +0000
Message-ID: <551730.patch.707b18a12a50@nixpkgs.nixlore.dev>
In-Reply-To: <551730@nixpkgs.nixlore.dev>
References: <551730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551730/commits/707b18a12a509808ad0a22b5a76c63fae81ebe09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uhashring/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uhashring/default.nix b/pkgs/development/python-modules/uhashring/default.nix
index 513dd2ddab72..06c7534bebf6 100644
--- a/pkgs/development/python-modules/uhashring/default.nix
+++ b/pkgs/development/python-modules/uhashring/default.nix
@@ -8,14 +8,14 @@
 }:
 buildPythonPackage rec {
   pname = "uhashring";
-  version = "2.4";
+  version = "2.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ultrabug";
     repo = "uhashring";
     tag = version;
-    hash = "sha256-6zNPExbcwTUne0lT8V6xp2Gf6J1VgG7Q93qizVOAc+k=";
+    hash = "sha256-rxYAqzyGqS+Pp70jD36bvXJHvMshUWbTvmqB+H+3BAM=";
   };
 
   build-system = [
