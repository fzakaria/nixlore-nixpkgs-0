From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powerhub: 2.0.7 -> 2.0.10
Date: Sat, 23 Aug 2025 20:26:32 +0000
Message-ID: <436284.patch.d46e5b5301e0@nixpkgs.nixlore.dev>
In-Reply-To: <436284@nixpkgs.nixlore.dev>
References: <436284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436284/commits/d46e5b5301e0e2b76dd786226845d34fc75dc1fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powerhub/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/powerhub/package.nix b/pkgs/by-name/po/powerhub/package.nix
index fcd5180ae4f6..7ab1d8a4f22a 100644
--- a/pkgs/by-name/po/powerhub/package.nix
+++ b/pkgs/by-name/po/powerhub/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "powerhub";
-  version = "2.0.7";
+  version = "2.0.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AdrianVollmer";
     repo = "PowerHub";
     tag = version;
-    hash = "sha256-ejdG/vMINyvToP8GAhRMdp/Jq8rZNBubDbRcg2i05lM=";
+    hash = "sha256-vZIdYjP7F7lUauOCkouwUpR/gO0gEjFR8HLqD3ZjS3E=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
