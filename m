From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aeidon: 2.0 -> 2.0.1
Date: Mon, 26 Oct 2026 17:48:57 +0000
Message-ID: <579313.patch.f77556bef848@nixpkgs.nixlore.dev>
In-Reply-To: <579313@nixpkgs.nixlore.dev>
References: <579313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579313/commits/f77556bef8482db33cbc034c10a9e34d82835975
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aeidon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aeidon/default.nix b/pkgs/development/python-modules/aeidon/default.nix
index 0dbab492944b..54daba47dc22 100644
--- a/pkgs/development/python-modules/aeidon/default.nix
+++ b/pkgs/development/python-modules/aeidon/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "aeidon";
-  version = "2.0";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "otsaloma";
     repo = "gaupol";
     tag = version;
-    hash = "sha256-vMmDG9oQ6u9J4f972EdbsI5Z3faGumlkUzXVmqtd+O4=";
+    hash = "sha256-qGoVCknjz2rLvS7TZrXvbCtYrtmtQA3e2Tnd5Wb9Dh4=";
   };
 
   build-system = [ hatchling ];
