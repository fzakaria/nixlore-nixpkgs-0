From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kmscon: enable `__structuredAttrs`
Date: Fri, 10 Apr 2026 11:34:45 +0000
Message-ID: <508583.patch.24970ea02cba@nixpkgs.nixlore.dev>
In-Reply-To: <508583@nixpkgs.nixlore.dev>
References: <508583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508583/commits/24970ea02cba5e6f4ffd3fb8f2fddb7307919761
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/km/kmscon/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
index cedf3862c60e..329c49f59af3 100644
--- a/pkgs/by-name/km/kmscon/package.nix
+++ b/pkgs/by-name/km/kmscon/package.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   depsBuildBuild = [
     buildPackages.stdenv.cc
