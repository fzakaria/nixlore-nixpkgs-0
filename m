From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cgtcalc: 0-unstable-2025-10-11 -> 0.1.0
Date: Sat, 28 Mar 2026 15:52:42 +0000
Message-ID: <504396.patch.082f7b91dfb0@nixpkgs.nixlore.dev>
In-Reply-To: <504396@nixpkgs.nixlore.dev>
References: <504396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504396/commits/082f7b91dfb0b056c26a1e3d11626730ab62bf73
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
