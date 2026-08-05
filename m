From: "ak2k" <19240940+ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] litestream: 0.5.15 -> 0.5.16
Date: Wed, 05 Aug 2026 15:31:20 +0000
Message-ID: <549567.patch.86860a4ff4cc@nixpkgs.nixlore.dev>
In-Reply-To: <549567@nixpkgs.nixlore.dev>
References: <549567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549567/commits/86860a4ff4cc4cdaaf01ee1bd563f2c9c9e2a445
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/litestream/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/litestream/package.nix b/pkgs/by-name/li/litestream/package.nix
index f39669e02425..6160743130e3 100644
--- a/pkgs/by-name/li/litestream/package.nix
+++ b/pkgs/by-name/li/litestream/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "litestream";
-  version = "0.5.15";
+  version = "0.5.16";
 
   src = fetchFromGitHub {
     owner = "benbjohnson";
     repo = "litestream";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-SsHyi7E/1dHEzFQgKr8eSi1fEf61iqTQ6Avr4c/h9j4=";
+    hash = "sha256-06ZQbOol87HZVaBFOyYbSasl3eHFcdwrYTnmProg9uY=";
   };
 
   ldflags = [
@@ -22,7 +22,7 @@ buildGoModule (finalAttrs: {
     "-X main.Version=${finalAttrs.version}"
   ];
 
-  vendorHash = "sha256-Ms33rbFjsWzGbLy9v6kFGl6b62QQI4XAZ4wr73g5udw=";
+  vendorHash = "sha256-xoJwxmQzWSQ055+W1I+hNyEcB3bfShCoAfdMU4Pckjc=";
 
   # httptest servers in tests
   __darwinAllowLocalNetworking = true;
