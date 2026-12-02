From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ranger: 1.9.4-unstable-2026-09-09 -> 1.9.4-unstable-2026-11-26
Date: Wed, 02 Dec 2026 10:18:42 +0000
Message-ID: <596539.patch.2eb2df24561c@nixpkgs.nixlore.dev>
In-Reply-To: <596539@nixpkgs.nixlore.dev>
References: <596539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596539/commits/2eb2df24561cd88b383c3c86167363ec7dd76354
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ranger/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
index 36411d065d3a..29aca5a74aea 100644
--- a/pkgs/by-name/ra/ranger/package.nix
+++ b/pkgs/by-name/ra/ranger/package.nix
@@ -19,14 +19,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "ranger";
-  version = "1.9.4-unstable-2026-09-09";
+  version = "1.9.4-unstable-2026-11-26";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ranger";
     repo = "ranger";
-    rev = "46e957af9762dd2fcaabfbef4d3c45c16edd1184";
-    hash = "sha256-y5b0NqOGGjNNbk40PJ62tMymCP03MB3UbJ5299MTQCw=";
+    rev = "4bd20bb023bcbaddb03a5bf6680817fc8a68d9e8";
+    hash = "sha256-tmwhDAdxDCvsFetu6a2Zk0oA/vhzASTnFuZRM8CEmdk=";
   };
 
   build-system = with python3Packages; [
