From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qdigidoc: 4.8.2 -> 4.9.0
Date: Mon, 17 Nov 2025 11:44:03 +0000
Message-ID: <462553.patch.1598e9d44a6e@nixpkgs.nixlore.dev>
In-Reply-To: <462553@nixpkgs.nixlore.dev>
References: <462553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462553/commits/1598e9d44a6edd123dfa36af0429851db708b3d0
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdigidoc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qd/qdigidoc/package.nix b/pkgs/by-name/qd/qdigidoc/package.nix
index 1bcfd43c85eb..ff8eaa1488bd 100644
--- a/pkgs/by-name/qd/qdigidoc/package.nix
+++ b/pkgs/by-name/qd/qdigidoc/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation rec {
   pname = "qdigidoc";
-  version = "4.8.2";
+  version = "4.9.0";
 
   src = fetchFromGitHub {
     owner = "open-eid";
     repo = "DigiDoc4-Client";
     tag = "v${version}";
-    hash = "sha256-HxFH1vpXXPVSYnaMrPOJwYCt8Z0pnOLrpixQlDkTN5w=";
+    hash = "sha256-lVx8Sqj9c8fvsPKjt3JDa59h44fvv6n7+odjrb00TPo=";
     fetchSubmodules = true;
   };
 
