From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] mealie: use Python 3.14
Date: Sat, 14 Nov 2026 16:29:32 +0000
Message-ID: <588260.patch.2d047d759995@nixpkgs.nixlore.dev>
In-Reply-To: <588260@nixpkgs.nixlore.dev>
References: <588260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588260/commits/2d047d759995bb82dbc831b5d76a0d6c51db5f92
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mealie/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 40f7b8f9181a..f576e6b2a734 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   makeWrapper,
   nixosTests,
-  python3,
+  python314,
   nltk-data,
   writeShellScript,
   nix-update-script,
@@ -90,7 +90,7 @@ let
     };
   };
 
-  python = python3;
+  python = python314;
   pythonpkgs = python.pkgs;
 in
 pythonpkgs.buildPythonApplication (finalAttrs: {
