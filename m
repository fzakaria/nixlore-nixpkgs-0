From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.constantdict: 2025.1.1 -> 2025.3
Date: Fri, 25 Jul 2025 11:27:46 +0000
Message-ID: <428289.patch.cd3c73c20a0f@nixpkgs.nixlore.dev>
In-Reply-To: <428289@nixpkgs.nixlore.dev>
References: <428289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428289/commits/cd3c73c20a0f84bc0d5a5e7365d3e7994b4d432e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/constantdict/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/constantdict/default.nix b/pkgs/development/python-modules/constantdict/default.nix
index a0c00d6a8fe7..88ec94219d8a 100644
--- a/pkgs/development/python-modules/constantdict/default.nix
+++ b/pkgs/development/python-modules/constantdict/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "constantdict";
-  version = "2025.1.1";
+  version = "2025.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "matthiasdiener";
     repo = "constantdict";
     tag = "v${version}";
-    hash = "sha256-M3duCafyJk/W3KIqP43ErXr/EfCj6/Sin6eCaaxyI5g=";
+    hash = "sha256-jX6g9xBteZOc/7Ob5N8eUSCycb6JoE5i38T52zknOTI=";
   };
 
   build-system = [
