From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ntirpc: 15.3 -> 15.7
Date: Tue, 06 Oct 2026 21:39:45 +0000
Message-ID: <571066.patch.45afc30ee152@nixpkgs.nixlore.dev>
In-Reply-To: <571066@nixpkgs.nixlore.dev>
References: <571066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571066/commits/45afc30ee152c23c2a83dcb55d5c7c8d3823d4fe
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntirpc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nt/ntirpc/package.nix b/pkgs/by-name/nt/ntirpc/package.nix
index add84ab0e091..de37bd9faf72 100644
--- a/pkgs/by-name/nt/ntirpc/package.nix
+++ b/pkgs/by-name/nt/ntirpc/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ntirpc";
-  version = "15.3"; # nixpkgs-update: no auto update
+  version = "15.7"; # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "nfs-ganesha";
     repo = "ntirpc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-qAeJ95yJTUADL62kM6OpDjkAA6abXRLsKDMrUgKFpwI=";
+    hash = "sha256-KoMsrw57z3gfOoIO+gdvDvI8nRmg3EwR9+316lY4Si0=";
   };
 
   outputs = [
