From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sem: 0.36.0 -> 0.37.0
Date: Tue, 06 Oct 2026 19:16:16 +0000
Message-ID: <570984.patch.ffde89cda5b0@nixpkgs.nixlore.dev>
In-Reply-To: <570984@nixpkgs.nixlore.dev>
References: <570984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570984/commits/ffde89cda5b057170fb7956e1506c2c5c9b8a0ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sem/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/sem/package.nix b/pkgs/by-name/se/sem/package.nix
index f98464a4d2ce..146dbefb382b 100644
--- a/pkgs/by-name/se/sem/package.nix
+++ b/pkgs/by-name/se/sem/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "sem";
-  version = "0.36.0";
+  version = "0.37.0";
 
   src = fetchFromGitHub {
     owner = "semaphoreci";
     repo = "cli";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-P3BXKwj1sjp7J89mOQueHN89EcQJaFMCd8+aRfIyccU=";
+    sha256 = "sha256-lDtJBogEDNWuBn0xgOLdy2OF81+6If/QkYb/FtVvQ/Q=";
   };
 
-  vendorHash = "sha256-XEr/vXamJ7GTRpXNdcVQ9PcUVvQ8EW3pmq/tEZMHSDo=";
+  vendorHash = "sha256-8DyLs19SGXJfGlibPJUKJauTRIXAK9MtIrmiD2i8lqU=";
   subPackages = [ "." ];
 
   ldflags = [
