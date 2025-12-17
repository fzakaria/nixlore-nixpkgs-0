From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.agate: 1.13.0 -> 1.14.0
Date: Wed, 17 Dec 2025 11:58:26 +0000
Message-ID: <471640.patch.f5b0bc4684c8@nixpkgs.nixlore.dev>
In-Reply-To: <471640@nixpkgs.nixlore.dev>
References: <471640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471640/commits/f5b0bc4684c8039a933d87e9f0f10dd6c9e71174
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/agate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/agate/default.nix b/pkgs/development/python-modules/agate/default.nix
index d1f44b39eb9a..c7c87ef1fe68 100644
--- a/pkgs/development/python-modules/agate/default.nix
+++ b/pkgs/development/python-modules/agate/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "agate";
-  version = "1.13.0";
+  version = "1.14.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "wireservice";
     repo = "agate";
     tag = version;
-    hash = "sha256-jDeme5eOuX9aQ+4A/pLnH/SuCOztyZzKdSBYKVC63Bk=";
+    hash = "sha256-Pp5pUOycDGzymIvwWoDAaOomTsxAfDNdSGwOG5a25Hc=";
   };
 
   build-system = [ setuptools ];
