From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atproto-goat: 0.2.9 -> 0.2.10
Date: Fri, 04 Dec 2026 13:23:00 +0000
Message-ID: <597501.patch.414130802889@nixpkgs.nixlore.dev>
In-Reply-To: <597501@nixpkgs.nixlore.dev>
References: <597501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597501/commits/414130802889319c80b951164ce8d3e6c3e572de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atproto-goat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/atproto-goat/package.nix b/pkgs/by-name/at/atproto-goat/package.nix
index 52fd8d0b098e..430b2ce5ff0c 100644
--- a/pkgs/by-name/at/atproto-goat/package.nix
+++ b/pkgs/by-name/at/atproto-goat/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "atproto-goat";
-  version = "0.2.9";
+  version = "0.2.10";
 
   src = fetchFromGitHub {
     owner = "bluesky-social";
     repo = "goat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-29qPlQDkHznSrLG9y295leedHR7ccLvvDLhzMxpV98I=";
+    hash = "sha256-ImyuuUEI6MLLXgXcgJKuVXZCQZmL1Nwf/R+fRt+D7G4=";
   };
 
   postPatch = ''
@@ -22,7 +22,7 @@ buildGoModule (finalAttrs: {
       --replace-fail '"github.com/earthboundkid/versioninfo/v2"' ""
   '';
 
-  vendorHash = "sha256-yrYSZ6WLXXPJ8GWcheR9EBelfudESU+LOMh2vuJ+h7I=";
+  vendorHash = "sha256-/t+AdUEAEB+ts24bpB5tw3knFd1rCTjgiyL47V9FHGM=";
 
   passthru.updateScript = nix-update-script { };
 
