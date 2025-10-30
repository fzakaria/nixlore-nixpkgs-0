From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bolt-launcher: 0.20.2 -> 0.20.4
Date: Thu, 30 Oct 2025 14:51:02 +0000
Message-ID: <457008.patch.991da65d5694@nixpkgs.nixlore.dev>
In-Reply-To: <457008@nixpkgs.nixlore.dev>
References: <457008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457008/commits/991da65d5694d551881d76db368d6f709f99da84
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bolt-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index 5f3752338424..9519fcf01228 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -40,14 +40,14 @@ in
 let
   bolt = stdenv.mkDerivation (finalAttrs: {
     pname = "bolt-launcher";
-    version = "0.20.2";
+    version = "0.20.4";
 
     src = fetchFromGitHub {
       owner = "AdamCake";
       repo = "bolt";
       tag = finalAttrs.version;
       fetchSubmodules = true;
-      hash = "sha256-FuBxZaTKGgaCqCiBEP5d0T44V7PQ4BNWJnckucqv+Cw=";
+      hash = "sha256-/d6+2KDUpe3gOSoGDILYQXOKBmeV1yp7iUbUQAGWC0c=";
     };
 
     nativeBuildInputs = [
