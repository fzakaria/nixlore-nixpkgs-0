From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ossapi: 5.3.1 -> 5.3.2
Date: Sun, 03 Aug 2025 19:52:01 +0000
Message-ID: <430730.patch.23a401b10436@nixpkgs.nixlore.dev>
In-Reply-To: <430730@nixpkgs.nixlore.dev>
References: <430730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430730/commits/23a401b10436d4b40c2ad65876b65b444fa27ab6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ossapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ossapi/default.nix b/pkgs/development/python-modules/ossapi/default.nix
index ad0e774d3d56..0869a8af0601 100644
--- a/pkgs/development/python-modules/ossapi/default.nix
+++ b/pkgs/development/python-modules/ossapi/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "ossapi";
-  version = "5.3.1";
+  version = "5.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tybug";
     repo = "ossapi";
     tag = "v${version}";
-    hash = "sha256-5a2kSdOHF0BM/ZjhtPc9O/BiZXeLuZFlXwVOJHnKYLI=";
+    hash = "sha256-sLzw/0RsA0PGxxQeVz4TGIpTMMlrZ0i4ZGolrz5S16E=";
   };
 
   build-system = [ setuptools ];
