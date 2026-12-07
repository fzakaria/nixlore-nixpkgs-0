From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopass-hibp: 1.17.5 -> 1.17.6
Date: Mon, 07 Dec 2026 03:42:21 +0000
Message-ID: <598582.patch.d1e101c723f4@nixpkgs.nixlore.dev>
In-Reply-To: <598582@nixpkgs.nixlore.dev>
References: <598582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598582/commits/d1e101c723f4beca7b3d4e790a3d8e1cd3fa0996
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopass-hibp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopass-hibp/package.nix b/pkgs/by-name/go/gopass-hibp/package.nix
index da724d6eeb81..378fa3e748c2 100644
--- a/pkgs/by-name/go/gopass-hibp/package.nix
+++ b/pkgs/by-name/go/gopass-hibp/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gopass-hibp";
-  version = "1.17.5";
+  version = "1.17.6";
 
   src = fetchFromGitHub {
     owner = "gopasspw";
     repo = "gopass-hibp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G40saaapEjrsWwNzve6Q+qbAWCklyZLXcihv4o377eU=";
+    hash = "sha256-IL2PiBjFj/GqM+U90NfjdhFgC1Esphp02EQMld5OPzQ=";
   };
 
-  vendorHash = "sha256-7/tHK79FhJaIiIlQ7hdXb5nSXNrYK1IPjfUBfqSlzmw=";
+  vendorHash = "sha256-4HVY/AozAujBP15VQq5D3cz9jKuRmW3bgpLTpHQW3To=";
 
   subPackages = [ "." ];
 
