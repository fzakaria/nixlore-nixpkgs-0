From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] litestream: 0.5.17 -> 0.5.18
Date: Tue, 03 Nov 2026 20:14:37 +0000
Message-ID: <582809.patch.05db515834c9@nixpkgs.nixlore.dev>
In-Reply-To: <582809@nixpkgs.nixlore.dev>
References: <582809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582809/commits/05db515834c9d2d0912d0daea67f67741a16df86
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/litestream/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/litestream/package.nix b/pkgs/by-name/li/litestream/package.nix
index 98e4ee741584..534b99275b2b 100644
--- a/pkgs/by-name/li/litestream/package.nix
+++ b/pkgs/by-name/li/litestream/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "litestream";
-  version = "0.5.17";
+  version = "0.5.18";
 
   src = fetchFromGitHub {
     owner = "benbjohnson";
     repo = "litestream";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-NOSyBKmxy+gtLFl4XgmU4xkKT06yRhEEdfcM0mB7ajU=";
+    hash = "sha256-W0lnkN3OXzYhoL8onhHH7Ef3QbhnESqf6D4ZZBUQCiQ=";
   };
 
   ldflags = [
@@ -22,7 +22,7 @@ buildGoModule (finalAttrs: {
     "-X main.Version=${finalAttrs.version}"
   ];
 
-  vendorHash = "sha256-IbnLypkKqtm+wceNXakdeML66fHNmuBRi+cWSFmUKWk=";
+  vendorHash = "sha256-1ca9kPr7CWOKJGUn0Xq5dYMCgSfroGPIZJSTkpPEl0U=";
 
   # httptest servers in tests
   __darwinAllowLocalNetworking = true;
