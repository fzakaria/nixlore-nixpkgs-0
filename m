From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ssort: 0.17.0 -> 0.19.0
Date: Tue, 10 Nov 2026 11:23:42 +0000
Message-ID: <586048.patch.f8070524e9c0@nixpkgs.nixlore.dev>
In-Reply-To: <586048@nixpkgs.nixlore.dev>
References: <586048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586048/commits/f8070524e9c092d596e7b9f426af6df83ad2578f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ssort/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ssort/default.nix b/pkgs/development/python-modules/ssort/default.nix
index 6e48b25120d4..05fe622fa84f 100644
--- a/pkgs/development/python-modules/ssort/default.nix
+++ b/pkgs/development/python-modules/ssort/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "ssort";
-  version = "0.17.0";
+  version = "0.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bwhmather";
     repo = "ssort";
     tag = version;
-    hash = "sha256-g2zEm0W+yaHbeWsnVhEnfITOaPACd1kG9fGOrkppWXY=";
+    hash = "sha256-lNM3ASlDKPqoEGfiQDKnK9Y7xjKIv8FggvhMBNlQyxI=";
   };
 
   # Upstream's release workflow generates src/ssort/_version.py, otherwise the version is 0.0.1+dev
