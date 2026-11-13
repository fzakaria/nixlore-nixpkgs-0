From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pinecone: 10.2.0 -> 10.3.0
Date: Fri, 13 Nov 2026 17:41:49 +0000
Message-ID: <587775.patch.d9739113f064@nixpkgs.nixlore.dev>
In-Reply-To: <587775@nixpkgs.nixlore.dev>
References: <587775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587775/commits/d9739113f064265ad1451dbe17d34757e9339943
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pinecone/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pinecone/default.nix b/pkgs/development/python-modules/pinecone/default.nix
index 312cd100fa7e..0b4f0eca7980 100644
--- a/pkgs/development/python-modules/pinecone/default.nix
+++ b/pkgs/development/python-modules/pinecone/default.nix
@@ -11,19 +11,19 @@
 
 buildPythonPackage rec {
   pname = "pinecone";
-  version = "10.2.0";
+  version = "10.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pinecone-io";
     repo = "python-sdk";
     tag = "v${version}";
-    hash = "sha256-cb0AO4F0x4RAzLA+wI1BCQ0GCrlPZg0oijqTHUwT2qQ=";
+    hash = "sha256-P/lDCfXCmLqQUxkWbH75zKq5XdocLvGIqjiE4dXCpQg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-AA2og2s8FmfTZD0f906DaZzvBRiYti3jCw0GCEJTHzM=";
+    hash = "sha256-ZCalE4tarPxQ5PpmyK4cQJ6Fet6ljR5m7ha7oaUZZHs=";
   };
 
   nativeBuildInputs = with rustPlatform; [
