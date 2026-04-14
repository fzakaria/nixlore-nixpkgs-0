From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cgtcalc: 0-unstable-2025-10-11 -> 0.1.0
Date: Tue, 14 Apr 2026 04:03:57 +0000
Message-ID: <509810.patch.a950b3486057@nixpkgs.nixlore.dev>
In-Reply-To: <509810@nixpkgs.nixlore.dev>
References: <509810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509810/commits/a950b34860579875dc3feb34ce68b2b1c8d894a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cgtcalc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cg/cgtcalc/package.nix b/pkgs/by-name/cg/cgtcalc/package.nix
index eae6cbd7e32e..4ccf6d607a83 100644
--- a/pkgs/by-name/cg/cgtcalc/package.nix
+++ b/pkgs/by-name/cg/cgtcalc/package.nix
@@ -13,7 +13,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cgtcalc";
-  version = "0-unstable-2025-10-11";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "mattjgalloway";
