From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kool: 3.6.0 -> 3.8.1
Date: Fri, 09 Oct 2026 18:51:37 +0000
Message-ID: <572214.patch.69c60ff52bb6@nixpkgs.nixlore.dev>
In-Reply-To: <572214@nixpkgs.nixlore.dev>
References: <572214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572214/commits/69c60ff52bb6ed60adc9715d32e734dde929247c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/kool/package.nix b/pkgs/by-name/ko/kool/package.nix
index 5f27659a2d67..6c6f0b8db726 100644
--- a/pkgs/by-name/ko/kool/package.nix
+++ b/pkgs/by-name/ko/kool/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "kool";
-  version = "3.6.0";
+  version = "3.8.1";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ buildGoModule (finalAttrs: {
     owner = "kool-dev";
     repo = "kool";
     tag = finalAttrs.version;
-    hash = "sha256-81UhlEAk8ZNC/G6tV2g8+VZVVrLJVV6Dji2pjmWIYb8=";
+    hash = "sha256-Nc3iwoirIHvbSPDGm7Y9mCbeurDLnCTjUXr4gob9l0I=";
   };
 
-  vendorHash = "sha256-IqUkIf0uk4iUTedTO5xRzjmJwHS+p6apo4E0WEEU6cc=";
+  vendorHash = "sha256-G453DRSMh9fT4SiFtl3PgmT2X8WzGJ0FNRYY4kmV3r0=";
 
   ldflags = [
     "-s"
