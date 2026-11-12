From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sioyek: 2.0.0-unstable-2026-10-31 -> 2.0.0-unstable-2026-11-04
Date: Thu, 12 Nov 2026 09:22:50 +0000
Message-ID: <587081.patch.9013372fe190@nixpkgs.nixlore.dev>
In-Reply-To: <587081@nixpkgs.nixlore.dev>
References: <587081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587081/commits/9013372fe190e8b84ac5733da8dc2380781f4b35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sioyek/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix
index 296bad9daf74..9d3cf6c264a0 100644
--- a/pkgs/by-name/si/sioyek/package.nix
+++ b/pkgs/by-name/si/sioyek/package.nix
@@ -15,13 +15,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sioyek";
-  version = "2.0.0-unstable-2026-10-31";
+  version = "2.0.0-unstable-2026-11-04";
 
   src = fetchFromGitHub {
     owner = "ahrm";
     repo = "sioyek";
-    rev = "84b10d0136a976a1284931b6f5aa4976873feecd";
-    hash = "sha256-Ka7Txn7E/OS958mBludtH4V6gtTw+AaOlSeOSMLfPtg=";
+    rev = "1e2f8037353724a83ccb10a697e28e295383e017";
+    hash = "sha256-wfV4Mwpj1WE00UMTE+8OzVTf3IwF5+ReM4NlBbsy5Ec=";
   };
 
   buildInputs = [
