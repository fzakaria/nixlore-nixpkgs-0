From: "Alex Ionescu" <github@ionescu.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] owntracks-recorder: update changelog URL
Date: Wed, 25 Mar 2026 03:44:28 +0000
Message-ID: <503243.patch.b8a7c81a2d4f@nixpkgs.nixlore.dev>
In-Reply-To: <503243@nixpkgs.nixlore.dev>
References: <503243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503243/commits/b8a7c81a2d4fbaf572505bd5d0aedd79b71f5c06
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owntracks-recorder/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ow/owntracks-recorder/package.nix b/pkgs/by-name/ow/owntracks-recorder/package.nix
index 8986dd570928..f51552a24125 100644
--- a/pkgs/by-name/ow/owntracks-recorder/package.nix
+++ b/pkgs/by-name/ow/owntracks-recorder/package.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Store and access data published by OwnTracks apps";
     homepage = "https://github.com/owntracks/recorder";
-    changelog = "https://github.com/owntracks/recorder/blob/master/Changelog";
+    changelog = "https://github.com/owntracks/recorder/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.aionescu ];
