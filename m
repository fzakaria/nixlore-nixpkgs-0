From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csso-cli: fix source
Date: Sun, 15 Feb 2026 19:35:53 +0000
Message-ID: <490802.patch.a1201d0226a4@nixpkgs.nixlore.dev>
In-Reply-To: <490802@nixpkgs.nixlore.dev>
References: <490802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490802/commits/a1201d0226a478244dabd24198d83a583e2ec6d3
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csso-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cs/csso-cli/package.nix b/pkgs/by-name/cs/csso-cli/package.nix
index 45ef023cbe9c..c7f3ceb1d2c1 100644
--- a/pkgs/by-name/cs/csso-cli/package.nix
+++ b/pkgs/by-name/cs/csso-cli/package.nix
@@ -9,12 +9,12 @@ buildNpmPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "css";
-    repo = "csso";
+    repo = "csso-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uPjRSBOFEl55gyObKEZMXGQ6eaQ3tBB48k5JgLGrbTw=";
+    hash = "sha256-mP3Q+7JlgIfPLZsCtYSpTBdV4+tT5qiEeP6fB87Wxw8=";
   };
 
-  npmDepsHash = "sha256-rGqj1vCswUfAQwM1Lk1qCWgUfzeefBONHeEn0NusOoc=";
+  npmDepsHash = "sha256-IKy4o/tcNo0Hy49aTKAoHhfsR3xUNFYeBuvSoZXh0UI=";
 
   dontNpmBuild = true;
 
