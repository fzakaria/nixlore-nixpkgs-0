From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixelfed: 0.12.7 -> 0.12.9
Date: Wed, 11 Nov 2026 09:36:03 +0000
Message-ID: <586638.patch.8872c9c1d3e6@nixpkgs.nixlore.dev>
In-Reply-To: <586638@nixpkgs.nixlore.dev>
References: <586638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586638/commits/8872c9c1d3e6a0a1f03c6646ea8db0de5e2d87d0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b01906ef253b9ac24be22ec4373cc923e1af1347)
---
 pkgs/by-name/pi/pixelfed/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pixelfed/package.nix b/pkgs/by-name/pi/pixelfed/package.nix
index 8270d35c6b73..b679fd10951d 100644
--- a/pkgs/by-name/pi/pixelfed/package.nix
+++ b/pkgs/by-name/pi/pixelfed/package.nix
@@ -12,16 +12,16 @@ let
 in
 php'.buildComposerProject2 (finalAttrs: {
   pname = "pixelfed";
-  version = "0.12.7";
+  version = "0.12.9";
 
   src = fetchFromGitHub {
     owner = "pixelfed";
     repo = "pixelfed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ay1WJWEPwzeTtScaj+g72lsoWODeHWtjnQT5aa6epbU=";
+    hash = "sha256-eWNpoCyKK7vDx4kCKsZhieMyZhTDC9FS6gVqLKPzviQ=";
   };
 
-  vendorHash = "sha256-RNJzvWrKfxr2uBFtc05N1pUfBmvy01JiJHMWgtJ01pA=";
+  vendorHash = "sha256-A7uHuE+9tfNMxtHhZL5+hsnW3qkJaPeKW119xB32qRM=";
 
   postInstall = ''
     chmod -R u+w $out/share
