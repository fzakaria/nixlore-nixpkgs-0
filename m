From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typeshed-client: 2.13.0 -> 2.15.0
Date: Sun, 18 Oct 2026 00:19:55 +0000
Message-ID: <575446.patch.5d403956f983@nixpkgs.nixlore.dev>
In-Reply-To: <575446@nixpkgs.nixlore.dev>
References: <575446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575446/commits/5d403956f983edcb6a6d86ae2882b464cf2b4e4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typeshed-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/typeshed-client/default.nix b/pkgs/development/python-modules/typeshed-client/default.nix
index b95e6bb681a3..ac4480f5a0bc 100644
--- a/pkgs/development/python-modules/typeshed-client/default.nix
+++ b/pkgs/development/python-modules/typeshed-client/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "typeshed-client";
-  version = "2.13.0";
+  version = "2.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JelleZijlstra";
     repo = "typeshed_client";
     tag = "v${version}";
-    hash = "sha256-n7iWe4zh2TqJD0Sv5L5BSHqxOcAmsZ8VLNfSOiPte4A=";
+    hash = "sha256-6mlg+I++JU7k9o4AeuAEs07TiIlGSmaYPoq0pn7JS7g=";
   };
 
   build-system = [ setuptools ];
