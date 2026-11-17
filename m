From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-readers-file: 0.7.0 -> 0.8.0
Date: Tue, 17 Nov 2026 15:14:18 +0000
Message-ID: <589553.patch.83e878501ae8@nixpkgs.nixlore.dev>
In-Reply-To: <589553@nixpkgs.nixlore.dev>
References: <589553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589553/commits/83e878501ae8efd6eec27f660475628c4a6412d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-readers-file/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-readers-file/default.nix b/pkgs/development/python-modules/llama-index-readers-file/default.nix
index b7e3b83e7603..62aed45f249a 100644
--- a/pkgs/development/python-modules/llama-index-readers-file/default.nix
+++ b/pkgs/development/python-modules/llama-index-readers-file/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-readers-file";
-  version = "0.7.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_readers_file";
     inherit (finalAttrs) version;
-    hash = "sha256-Mo4/5dptphcuPXG2C1x2wWdnB7IgyPxH7fqnlfmu/RY=";
+    hash = "sha256-OcJuQDKy2zxYYZHM34bPRQI5ZBh6Z8cq9L8TSVZbCBs=";
   };
 
   pythonRelaxDeps = [
