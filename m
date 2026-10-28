From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lnd: 0.21.4-beta -> 0.21.5-beta
Date: Wed, 28 Oct 2026 18:12:48 +0000
Message-ID: <580175.patch.3643b8ede59d@nixpkgs.nixlore.dev>
In-Reply-To: <580175@nixpkgs.nixlore.dev>
References: <580175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580175/commits/3643b8ede59d215615c14064275c17dd9141f87b
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ln/lnd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ln/lnd/package.nix b/pkgs/by-name/ln/lnd/package.nix
index 9aec96afd40f..4e9411ae1bee 100644
--- a/pkgs/by-name/ln/lnd/package.nix
+++ b/pkgs/by-name/ln/lnd/package.nix
@@ -23,16 +23,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "lnd";
-  version = "0.21.4-beta";
+  version = "0.21.5-beta";
 
   src = fetchFromGitHub {
     owner = "lightningnetwork";
     repo = "lnd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-SCoUMVFi7svhbNuBMeFIGaIPDVsKlL8YAjuD5nKSU2g=";
+    hash = "sha256-GXn0QE0pJ4P0ZAHd+tgRERdST7ZxRRoElR0YXSEQLGo=";
   };
 
-  vendorHash = "sha256-wLIyIwfvM7pP4p6wMEXsNPzHBtnlCnLSqMUFW5L7FyQ=";
+  vendorHash = "sha256-IHMuTwyc+aTPYECdfI5QCijFzXWuAQtZiDlZaLnhjcY=";
 
   subPackages = [
     "cmd/lncli"
