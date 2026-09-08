From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.troi: 2026.07.31.0 -> 2026.09.01.0
Date: Tue, 08 Sep 2026 18:40:00 +0000
Message-ID: <561367.patch.56fca05452a3@nixpkgs.nixlore.dev>
In-Reply-To: <561367@nixpkgs.nixlore.dev>
References: <561367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561367/commits/56fca05452a3076671e80bd5841a29c86c55d45d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/troi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/troi/default.nix b/pkgs/development/python-modules/troi/default.nix
index f914de599429..17f76335f3f8 100644
--- a/pkgs/development/python-modules/troi/default.nix
+++ b/pkgs/development/python-modules/troi/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "troi";
-  version = "2026.07.31.0";
+  version = "2026.09.01.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "metabrainz";
     repo = "troi-recommendation-playground";
     tag = "v${version}";
-    hash = "sha256-SG2o6ng6aCVMNNv6nTO3FG4A8GCrMOsxSiM69r3QX0c=";
+    hash = "sha256-nYvkPTvj44hwrvjoTtyD8GpyuRpqW3Dup0eTvhh7+5U=";
   };
 
   build-system = [
