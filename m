From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free5gc-tngf: 1.1.5 -> 1.1.6
Date: Sat, 03 Oct 2026 10:20:26 +0000
Message-ID: <569744.patch.ceb14969cdaf@nixpkgs.nixlore.dev>
In-Reply-To: <569744@nixpkgs.nixlore.dev>
References: <569744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569744/commits/ceb14969cdaff535cea28fa4b1214eac6c0967a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free5gc-tngf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/free5gc-tngf/package.nix b/pkgs/by-name/fr/free5gc-tngf/package.nix
index 1a160ccf9472..ff843fa485f0 100644
--- a/pkgs/by-name/fr/free5gc-tngf/package.nix
+++ b/pkgs/by-name/fr/free5gc-tngf/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "free5gc-tngf";
-  version = "1.1.5";
+  version = "1.1.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "free5gc";
     repo = "tngf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KUajR5eQh1QNC6LqKXhG2G4Zd2uJJrpyITEUBlax+xE=";
+    hash = "sha256-U0x4BnVUDtxG6jsDorJVeynWmfRGZT5HckOUxSVZ1J8=";
   };
 
-  vendorHash = "sha256-dsFnlB0SvZaUZfOifYHAZMusWj9CgJR6mi1ZpMeNyw8=";
+  vendorHash = "sha256-dCfa6Zo08uKDBR1dBTzOIoTAbN1r7xUaBB210aBgXEw=";
 
   ldflags = [
     "-X github.com/free5gc/util/version.VERSION=v${finalAttrs.version}"
