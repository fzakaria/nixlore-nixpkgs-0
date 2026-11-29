From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightning-terminal: 0.17.11 -> 0.17.12
Date: Sun, 29 Nov 2026 21:35:19 +0000
Message-ID: <595237.patch.d2c223800649@nixpkgs.nixlore.dev>
In-Reply-To: <595237@nixpkgs.nixlore.dev>
References: <595237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595237/commits/d2c223800649e86782fa57c565d95392f625ae33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightning-terminal/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
index 8d4d2ea396e5..d0b311e955f0 100644
--- a/pkgs/by-name/li/lightning-terminal/package.nix
+++ b/pkgs/by-name/li/lightning-terminal/package.nix
@@ -23,12 +23,12 @@
 
 buildGoModule rec {
   pname = "lightning-terminal";
-  version = "0.17.11";
+  version = "0.17.12";
   src = fetchFromGitHub {
     owner = "lightninglabs";
     repo = "lightning-terminal";
     tag = "v${version}";
-    hash = "sha256-C/D9K1kxJ3BIj+O3DhUqtsGl3g0bj2eAUg6L3oPzUTM=";
+    hash = "sha256-w+O4pMkWIw7kY+y6QVp9p/d3GECgWhYbaCMzmGbp1HQ=";
     leaveDotGit = true;
     # Populate values that require us to use git.
     postFetch = ''
@@ -41,7 +41,7 @@ buildGoModule rec {
     '';
   };
 
-  vendorHash = "sha256-DLU2pRlWH80EtjsW7ws7ais6WNlOd+kDINj/PijWFBU=";
+  vendorHash = "sha256-FdV69VGyY8uV+beEMOOw2V9eVWRqGulUMg0TbsLSI48=";
 
   buildInputs = [ lightning-app ];
   postUnpack = ''
@@ -171,7 +171,7 @@ buildGoModule rec {
     version = "0.0.1";
     yarnOfflineCache = fetchYarnDeps {
       yarnLock = "${src}/app/yarn.lock";
-      hash = "sha256-1Rs6Eq7WRFi5tOSwlMNGpG6TgzYzcuQnifGyAuqXdjI=";
+      hash = "sha256-E6KQIzuREf63+PI8q76re1/PXG2Y0AxMop4/hovmzeY=";
     };
 
     nativeBuildInputs = [
