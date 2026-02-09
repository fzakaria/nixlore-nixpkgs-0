From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stumpy: 1.13.0 -> 1.14.1
Date: Mon, 09 Feb 2026 03:31:42 +0000
Message-ID: <488578.patch.fd300c2df73a@nixpkgs.nixlore.dev>
In-Reply-To: <488578@nixpkgs.nixlore.dev>
References: <488578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488578/commits/fd300c2df73ae56559f7acb7ba5023aad0933ec9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stumpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stumpy/default.nix b/pkgs/development/python-modules/stumpy/default.nix
index 08dd9f0a0785..e3b6cca1a948 100644
--- a/pkgs/development/python-modules/stumpy/default.nix
+++ b/pkgs/development/python-modules/stumpy/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "stumpy";
-  version = "1.13.0";
+  version = "1.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TDAmeritrade";
     repo = "stumpy";
     tag = "v${version}";
-    hash = "sha256-S+Rb6pHphXfbqz4VMnN1p7ZrlWB/g7XCdy/T5/Q8VD8=";
+    hash = "sha256-wBOOYN9UVjc+++lYzgL2+ZqyhLTZOpd5baxYRi2HFJA=";
   };
 
   build-system = [
