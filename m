From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mboxshell: 1.2.2 -> 1.4.1
Date: Sat, 14 Nov 2026 20:16:53 +0000
Message-ID: <588328.patch.38fcf77d10d1@nixpkgs.nixlore.dev>
In-Reply-To: <588328@nixpkgs.nixlore.dev>
References: <588328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588328/commits/38fcf77d10d1cac584f8bc2f4ff96f210db3d2ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mb/mboxshell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mb/mboxshell/package.nix b/pkgs/by-name/mb/mboxshell/package.nix
index ee74cc409689..2d985bdf20c0 100644
--- a/pkgs/by-name/mb/mboxshell/package.nix
+++ b/pkgs/by-name/mb/mboxshell/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mboxshell";
-  version = "1.2.2";
+  version = "1.4.1";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "dcarrero";
     repo = "mboxshell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8I+3y7Kw743O3eJBqJkIXKkYG7Zo1Z1pcTqA1ffuYcc=";
+    hash = "sha256-XXINn0XxEutliBucSnS+pUPX7mcdFwrvmcQocSxd5Fc=";
   };
 
-  cargoHash = "sha256-8zdNnr2Wi7SLIkWyYOQKd1AzamVfA9kYKqXbkALVBBM=";
+  cargoHash = "sha256-zeXEA4VL4zxhE6sVusmm3Wn50nGoaEpNS9g2nbs1WNk=";
 
   nativeBuildInputs = [ installShellFiles ];
 
