From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.markdown2: 2.5.4 -> 2.5.5
Date: Thu, 05 Mar 2026 03:12:41 +0000
Message-ID: <496764.patch.5dad4a8d6bab@nixpkgs.nixlore.dev>
In-Reply-To: <496764@nixpkgs.nixlore.dev>
References: <496764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496764/commits/5dad4a8d6babd6f7bb66ee7fcb0ea67ad9ad2572
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/markdown2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/markdown2/default.nix b/pkgs/development/python-modules/markdown2/default.nix
index 734c2b4a1956..94f58da38794 100644
--- a/pkgs/development/python-modules/markdown2/default.nix
+++ b/pkgs/development/python-modules/markdown2/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "markdown2";
-  version = "2.5.4";
+  version = "2.5.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "trentm";
     repo = "python-markdown2";
     tag = version;
-    hash = "sha256-2w11vVzZUS6HzXmZT+Ag5rPqRnn/tlLnHL4xIDv0l+g=";
+    hash = "sha256-h0vzv59RsceTZSvFF9DX5D6YanAKMTG3cNc1napXMyI=";
   };
 
   build-system = [ setuptools ];
