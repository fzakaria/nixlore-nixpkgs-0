From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdigidoc: 4.8.2 -> 4.9.0
Date: Mon, 10 Nov 2025 19:12:42 +0000
Message-ID: <460435.patch.af508bd09c92@nixpkgs.nixlore.dev>
In-Reply-To: <460435@nixpkgs.nixlore.dev>
References: <460435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460435/commits/af508bd09c9257b6b2d4bda115d911d34f6ceb9d
X-GitHub-Login: r-ryantm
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
 
