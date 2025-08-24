From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.bjoern: 3.2.1 -> 3.2.2
Date: Sun, 24 Aug 2025 01:02:42 +0000
Message-ID: <436323.patch.bc75642e58b7@nixpkgs.nixlore.dev>
In-Reply-To: <436323@nixpkgs.nixlore.dev>
References: <436323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436323/commits/bc75642e58b7ad9c8140628ccc030957575104c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bjoern/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bjoern/default.nix b/pkgs/development/python-modules/bjoern/default.nix
index cbcb7be585c5..e7eb25058871 100644
--- a/pkgs/development/python-modules/bjoern/default.nix
+++ b/pkgs/development/python-modules/bjoern/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "bjoern";
-  version = "3.2.1";
+  version = "3.2.2";
   format = "setuptools";
 
   # tests are not published to pypi anymore
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "jonashaag";
     repo = "bjoern";
     rev = version;
-    hash = "sha256-d7u/lEh2Zr5NYWYu4Zr7kgyeOIQuHQLYrZeiZMHbpio=";
+    hash = "sha256-drFLM6GsgrM8atQDxmb3/1bpj+C1WetQLjNbZqCTzog=";
     fetchSubmodules = true; # fetch http-parser and statsd-c-client submodules
   };
 
