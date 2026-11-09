From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gocron: 0.14.1 -> 0.14.2
Date: Mon, 09 Nov 2026 13:50:17 +0000
Message-ID: <585474.patch.578bcac89a65@nixpkgs.nixlore.dev>
In-Reply-To: <585474@nixpkgs.nixlore.dev>
References: <585474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585474/commits/578bcac89a65e2b0d0bdcce6a5c8d65d1491d15a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gocron/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gocron/package.nix b/pkgs/by-name/go/gocron/package.nix
index 2d3cdc7fa6a7..1130b9418d29 100644
--- a/pkgs/by-name/go/gocron/package.nix
+++ b/pkgs/by-name/go/gocron/package.nix
@@ -14,14 +14,14 @@
 buildGo127Module (finalAttrs: {
 
   pname = "gocron";
-  version = "0.14.1";
+  version = "0.14.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "flohoss";
     repo = "gocron";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kZZVvqKvUPh4K6cfeacHq4/f7mh9Ps46e3xnE1OYFEA=";
+    hash = "sha256-Wd0KJoYMOx/Zi9/W+7/FVlq18GbSu46djzxnOT1HgWU=";
   };
 
   gocron-web = buildNpmPackage (finalAttrsWebassets: {
@@ -43,7 +43,7 @@ buildGo127Module (finalAttrs: {
 
   });
 
-  vendorHash = "sha256-sN3eqSISQ3Zw6siT88cVgz6liDzg2M/aI83f20ZWM6Q=";
+  vendorHash = "sha256-iYSeisqsHKJpJRf0kyweEu4iWVhQuxr2z9cshlEESs4=";
 
   postPatch = ''
     substituteInPlace handlers/web.go \
