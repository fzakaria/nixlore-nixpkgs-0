From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cjdns: 22.3 -> 22.4
Date: Sun, 22 Nov 2026 00:51:46 +0000
Message-ID: <591537.patch.2885382bb39b@nixpkgs.nixlore.dev>
In-Reply-To: <591537@nixpkgs.nixlore.dev>
References: <591537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591537/commits/2885382bb39b3cec71a79bb7b3bcb4d015995669
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cj/cjdns/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cj/cjdns/package.nix b/pkgs/by-name/cj/cjdns/package.nix
index e9e8f81cae95..be81a07a5c3d 100644
--- a/pkgs/by-name/cj/cjdns/package.nix
+++ b/pkgs/by-name/cj/cjdns/package.nix
@@ -15,13 +15,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cjdns";
-  version = "22.3";
+  version = "22.4";
 
   src = fetchFromGitHub {
     owner = "cjdelisle";
     repo = "cjdns";
     tag = "cjdns-v${finalAttrs.version}";
-    hash = "sha256-A5KPcjFrCIYhT/6W+J4Nvb1y23cAgv9M6PWcyN43st4=";
+    hash = "sha256-iq4w9ngQ8itXCnDMhPYTlJfootVU1kFEcvaa1zbRSV0=";
   };
 
   patches = [
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     })
   ];
 
-  cargoHash = "sha256-tob45/99svE0R1Kk7G1+H7waBWYmI9VKC8ffl3ZmdcU=";
+  cargoHash = "sha256-NKZc/3zjtRZYKUwyUSarwULL21FTRfrS1wXQPp1cZqI=";
 
   nativeBuildInputs = [
     which
