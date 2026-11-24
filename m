From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ntirpc: 15.7 -> 15.11
Date: Tue, 24 Nov 2026 20:48:53 +0000
Message-ID: <592700.patch.45894470e001@nixpkgs.nixlore.dev>
In-Reply-To: <592700@nixpkgs.nixlore.dev>
References: <592700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592700/commits/45894470e001238bda53ae75eebaa3dd8a60e327
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntirpc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nt/ntirpc/package.nix b/pkgs/by-name/nt/ntirpc/package.nix
index de37bd9faf72..899aa70125ce 100644
--- a/pkgs/by-name/nt/ntirpc/package.nix
+++ b/pkgs/by-name/nt/ntirpc/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ntirpc";
-  version = "15.7"; # nixpkgs-update: no auto update
+  version = "15.11"; # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "nfs-ganesha";
     repo = "ntirpc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-KoMsrw57z3gfOoIO+gdvDvI8nRmg3EwR9+316lY4Si0=";
+    hash = "sha256-CgSRianPcCuWyTY+VKMK3aQXjhBO7F7pDlY8oUAdTag=";
   };
 
   outputs = [
