From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autobrr: 1.71.0 -> 1.72.1
Date: Sat, 07 Feb 2026 11:24:30 +0000
Message-ID: <487922.patch.5d1ab6066b0f@nixpkgs.nixlore.dev>
In-Reply-To: <487922@nixpkgs.nixlore.dev>
References: <487922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487922/commits/5d1ab6066b0fdd80a9f4d46f8103f38b76ef265b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autobrr/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
index c0138460bccb..9c9c0c7f20de 100644
--- a/pkgs/by-name/au/autobrr/package.nix
+++ b/pkgs/by-name/au/autobrr/package.nix
@@ -15,12 +15,12 @@
 
 let
   pname = "autobrr";
-  version = "1.71.0";
+  version = "1.72.1";
   src = fetchFromGitHub {
     owner = "autobrr";
     repo = "autobrr";
     tag = "v${version}";
-    hash = "sha256-JAWnH0S7gDBwmQXpogiTCIWWfQkrI5wOjWkV6+ANcnc=";
+    hash = "sha256-COrcR4SjP5JNdjo/AsDvl9kSG+K7e8/bkZiHwA6jEGA=";
   };
 
   autobrr-web = stdenvNoCC.mkDerivation {
@@ -45,7 +45,7 @@ let
         ;
       pnpm = pnpm_9;
       fetcherVersion = 1;
-      hash = "sha256-LOY8fLGsX966MyH4w+pa9tm/5HS6LnGwd51cj8TG6Mk=";
+      hash = "sha256-h3f6fCV83XMiz6Beuzout/xUT09iI0dbyc/Z1R4Z8lQ=";
     };
 
     postBuild = ''
@@ -65,7 +65,7 @@ buildGoModule rec {
     src
     ;
 
-  vendorHash = "sha256-avgMRD5WSjXVVJ8r0Rq0IhfwPvxc/Sq9JxzX0rQimWI=";
+  vendorHash = "sha256-9FRJywR1fza8VKjEXHnl7rAYclKme1mTKHI02OcrUw0=";
 
   preBuild = ''
     cp -r ${autobrr-web}/* web/dist
