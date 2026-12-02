From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdnet: 1.18.2 -> 1.18.3
Date: Wed, 02 Dec 2026 15:49:53 +0000
Message-ID: <596681.patch.195058702832@nixpkgs.nixlore.dev>
In-Reply-To: <596681@nixpkgs.nixlore.dev>
References: <596681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596681/commits/1950587028320da02713ee0a8d6bc7ffa18e5f85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdnet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libdnet/package.nix b/pkgs/by-name/li/libdnet/package.nix
index 53ae56412046..b850ec068e6e 100644
--- a/pkgs/by-name/li/libdnet/package.nix
+++ b/pkgs/by-name/li/libdnet/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdnet";
-  version = "1.18.2";
+  version = "1.18.3";
 
   enableParallelBuilding = true;
 
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ofalk";
     repo = "libdnet";
     tag = "libdnet-${finalAttrs.version}";
-    hash = "sha256-MPNIkgsBG/ZtsGYTRO258oCYR/RVFN3xav+UizMFeV0=";
+    hash = "sha256-AGgb42T5Gz4A7AuT1UQXPL/qfYKb8LHH49JbS45rfVM=";
   };
 
   nativeBuildInputs = [
