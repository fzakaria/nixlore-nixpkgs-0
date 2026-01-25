From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turso: 0.4.0 -> 0.4.4-pre.3
Date: Sun, 25 Jan 2026 01:56:23 +0000
Message-ID: <483533.patch.2d2fb3351b98@nixpkgs.nixlore.dev>
In-Reply-To: <483533@nixpkgs.nixlore.dev>
References: <483533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483533/commits/2d2fb3351b98d1fefc325f80ed66db4980247585
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turso/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/turso/package.nix b/pkgs/by-name/tu/turso/package.nix
index 2b5e45919ee8..12e1127ef93c 100644
--- a/pkgs/by-name/tu/turso/package.nix
+++ b/pkgs/by-name/tu/turso/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "turso";
-  version = "0.4.0";
+  version = "0.4.4-pre.3";
 
   src = fetchFromGitHub {
     owner = "tursodatabase";
     repo = "turso";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-94ow9LUouifdE3ml2iyo72Y0nQSSLfnU5qnNHiJHqKw=";
+    hash = "sha256-VT5ErH0h3eotOlEeyoARy+KD9iiDOVhfXSy8sVT8uDk=";
   };
 
-  cargoHash = "sha256-c6PIrbRclU/l7wuhOIANBgCnRu2Y/UoUeZA/eg13KoA=";
+  cargoHash = "sha256-82PzmCikp9Hkn8px/Wml1SbEJrQUeGJ5sHYy50nLFQg=";
 
   cargoBuildFlags = [
     "-p"
