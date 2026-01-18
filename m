From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turso: 0.4.0 -> 0.5.0-pre.1
Date: Sun, 18 Jan 2026 09:07:03 +0000
Message-ID: <481263.patch.fc41f81cb91a@nixpkgs.nixlore.dev>
In-Reply-To: <481263@nixpkgs.nixlore.dev>
References: <481263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481263/commits/fc41f81cb91a499888185365656f79d9ae9bc6cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turso/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/turso/package.nix b/pkgs/by-name/tu/turso/package.nix
index 2b5e45919ee8..22db6a8bc9c4 100644
--- a/pkgs/by-name/tu/turso/package.nix
+++ b/pkgs/by-name/tu/turso/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "turso";
-  version = "0.4.0";
+  version = "0.5.0-pre.1";
 
   src = fetchFromGitHub {
     owner = "tursodatabase";
     repo = "turso";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-94ow9LUouifdE3ml2iyo72Y0nQSSLfnU5qnNHiJHqKw=";
+    hash = "sha256-sp0xKAmshQPQd3vnrsRFhhXGzkQwNNcyzx8caT2fFGs=";
   };
 
-  cargoHash = "sha256-c6PIrbRclU/l7wuhOIANBgCnRu2Y/UoUeZA/eg13KoA=";
+  cargoHash = "sha256-1EvDQYyyULPUOIWBFwWPAFqBppv5LjhJn6JUfeGYxFA=";
 
   cargoBuildFlags = [
     "-p"
