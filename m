From: "Alex Ionescu" <github@ionescu.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] owntracks-recorder: add aionescu as maintainer
Date: Wed, 25 Mar 2026 03:44:27 +0000
Message-ID: <503243.patch.7af3192acb10@nixpkgs.nixlore.dev>
In-Reply-To: <503243@nixpkgs.nixlore.dev>
References: <503243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503243/commits/7af3192acb1090d57c18f3e92211b2b5b6e0379f
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owntracks-recorder/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ow/owntracks-recorder/package.nix b/pkgs/by-name/ow/owntracks-recorder/package.nix
index 4ef530953448..8986dd570928 100644
--- a/pkgs/by-name/ow/owntracks-recorder/package.nix
+++ b/pkgs/by-name/ow/owntracks-recorder/package.nix
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/owntracks/recorder/blob/master/Changelog";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.aionescu ];
     mainProgram = "ot-recorder";
   };
 })
