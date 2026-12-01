From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gocron: 0.14.2 -> 0.14.3
Date: Tue, 01 Dec 2026 20:48:45 +0000
Message-ID: <596252.patch.2dffc91584c2@nixpkgs.nixlore.dev>
In-Reply-To: <596252@nixpkgs.nixlore.dev>
References: <596252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596252/commits/2dffc91584c2bc050d67ec89dadceea8a326a3fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gocron/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gocron/package.nix b/pkgs/by-name/go/gocron/package.nix
index 1130b9418d29..0e27b43a5c88 100644
--- a/pkgs/by-name/go/gocron/package.nix
+++ b/pkgs/by-name/go/gocron/package.nix
@@ -14,14 +14,14 @@
 buildGo127Module (finalAttrs: {
 
   pname = "gocron";
-  version = "0.14.2";
+  version = "0.14.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "flohoss";
     repo = "gocron";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Wd0KJoYMOx/Zi9/W+7/FVlq18GbSu46djzxnOT1HgWU=";
+    hash = "sha256-UV30DSjMRNXWacJ1Vcj4Nb2yhZ0Wn9xjWtQ5w8gIRzc=";
   };
 
   gocron-web = buildNpmPackage (finalAttrsWebassets: {
@@ -29,7 +29,7 @@ buildGo127Module (finalAttrs: {
     src = "${finalAttrs.src}/web";
     inherit (finalAttrs) version;
 
-    npmDepsHash = "sha256-iBoiL7E6W/jKHTCV5yoGbS+S6oJPfFZtVAboeKVYuU4=";
+    npmDepsHash = "sha256-Y89piuTMeEVtgiiFAjWuROcOV0bEUalzUZ57lrYqpYc=";
 
     dontNpmInstall = true;
 
@@ -43,7 +43,7 @@ buildGo127Module (finalAttrs: {
 
   });
 
-  vendorHash = "sha256-iYSeisqsHKJpJRf0kyweEu4iWVhQuxr2z9cshlEESs4=";
+  vendorHash = "sha256-1aLtT5/YDCbCqbyVHHcKxQyJvN6U1OnV4gx4xH9Aq3U=";
 
   postPatch = ''
     substituteInPlace handlers/web.go \
