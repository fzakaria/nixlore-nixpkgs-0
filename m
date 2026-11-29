From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-text-splitters: 1.1.3 -> 1.2.0
Date: Sun, 29 Nov 2026 14:42:23 +0000
Message-ID: <595062.patch.069183876556@nixpkgs.nixlore.dev>
In-Reply-To: <595062@nixpkgs.nixlore.dev>
References: <595062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595062/commits/069183876556967679aec9dbf2dba5ca8d723c04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-text-splitters/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-text-splitters/default.nix b/pkgs/development/python-modules/langchain-text-splitters/default.nix
index e482158e7daa..8bd662d432ae 100644
--- a/pkgs/development/python-modules/langchain-text-splitters/default.nix
+++ b/pkgs/development/python-modules/langchain-text-splitters/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-text-splitters";
-  version = "1.1.3";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-text-splitters==${finalAttrs.version}";
-    hash = "sha256-VLNOWi+qaOfkwXEZqu+M/PX/hr66WC5K1XdIt49giNM=";
+    hash = "sha256-jzUPh+HY8ilpT0WXqgyI/7tEQ+E2ycF373trrzpnTHA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/text-splitters";
