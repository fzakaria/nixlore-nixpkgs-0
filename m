From: "Gus" <58223632+thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seanime: 3.3.1 -> 3.4.3
Date: Tue, 27 Jan 2026 14:13:00 +0000
Message-ID: <484393.patch.e610ac69672c@nixpkgs.nixlore.dev>
In-Reply-To: <484393@nixpkgs.nixlore.dev>
References: <484393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484393/commits/e610ac69672c863a8efec1207173c3611db0f2cc
X-GitHub-Login: thegu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seanime/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/seanime/package.nix b/pkgs/by-name/se/seanime/package.nix
index ec390606490d..0a42d1490413 100644
--- a/pkgs/by-name/se/seanime/package.nix
+++ b/pkgs/by-name/se/seanime/package.nix
@@ -7,12 +7,12 @@
   ffmpeg,
 }:
 let
-  version = "3.3.1";
+  version = "3.4.3";
   src = fetchFromGitHub {
     owner = "5rahim";
     repo = "seanime";
     rev = "v${version}";
-    hash = "sha256-kK5f/71/LuBVNJLiMfPJsJjxvf6ZorGxtVwC9rX2MEk=";
+    hash = "sha256-MrO8SuS6d1v3SKmnGBDXGHmxhYdPxr11FdKKZrGU9Hc=";
   };
 
   seanime-web = buildNpmPackage {
@@ -54,7 +54,7 @@ buildGoModule {
 
   inherit src version;
 
-  vendorHash = "sha256-6KM3fGpK78wRnP+PKSY/NKexzz/3WxBDRkhnQzoE5KY=";
+  vendorHash = "sha256-LFilsAAuPbNg2KI4aPUbNYjufPk1P3VLcAv1qfMu0p0=";
 
   preBuild = ''
     cp -r ${seanime-web}/web .
