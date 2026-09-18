From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ntirpc: 15.2 -> 15.3
Date: Fri, 18 Sep 2026 12:14:34 +0000
Message-ID: <564566.patch.1e8c5e5d4d0b@nixpkgs.nixlore.dev>
In-Reply-To: <564566@nixpkgs.nixlore.dev>
References: <564566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564566/commits/1e8c5e5d4d0b6757cd4208ff79557ba4116b5fd7
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntirpc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nt/ntirpc/package.nix b/pkgs/by-name/nt/ntirpc/package.nix
index 2a41877d84de..add84ab0e091 100644
--- a/pkgs/by-name/nt/ntirpc/package.nix
+++ b/pkgs/by-name/nt/ntirpc/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ntirpc";
-  version = "15.2"; # nixpkgs-update: no auto update
+  version = "15.3"; # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "nfs-ganesha";
     repo = "ntirpc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-YlWt2S2dggLATIBYb1hr281aeZ3AOWMzMt45tYOk6J8=";
+    hash = "sha256-qAeJ95yJTUADL62kM6OpDjkAA6abXRLsKDMrUgKFpwI=";
   };
 
   outputs = [
