From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fugashi: 1.5.1 -> 1.5.2dev0
Date: Tue, 21 Oct 2025 08:47:00 +0000
Message-ID: <454139.patch.769bd5345352@nixpkgs.nixlore.dev>
In-Reply-To: <454139@nixpkgs.nixlore.dev>
References: <454139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454139/commits/769bd53453527c51b1999649976390838569f719
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fugashi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fugashi/default.nix b/pkgs/development/python-modules/fugashi/default.nix
index b2e5997ace6b..96c31290923d 100644
--- a/pkgs/development/python-modules/fugashi/default.nix
+++ b/pkgs/development/python-modules/fugashi/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "fugashi";
-  version = "1.5.1";
+  version = "1.5.2dev0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "polm";
     repo = "fugashi";
     tag = "v${version}";
-    hash = "sha256-rkQskRz7lgVBrqBeyj9kWO2/7POrZ0TaM+Z7mhpZLvM=";
+    hash = "sha256-Uhu1CyexlXyoKHp07mjF5V64RTP53bDof5STRbaIp30=";
   };
 
   postPatch = ''
