From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wivrn: fix license
Date: Sun, 29 Nov 2026 21:38:07 +0000
Message-ID: <595238.patch.4e58a277a4dd@nixpkgs.nixlore.dev>
In-Reply-To: <595238@nixpkgs.nixlore.dev>
References: <595238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595238/commits/4e58a277a4dd53f3e8523a0acebe1dc816ad97fd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c413712a6f388eb9f126c4bf27e201269a1ef945)
---
 pkgs/by-name/wi/wivrn/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
index c61b799d0d2b..a1bd6f966a7c 100644
--- a/pkgs/by-name/wi/wivrn/package.nix
+++ b/pkgs/by-name/wi/wivrn/package.nix
@@ -208,7 +208,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "OpenXR streaming application to a standalone headset";
     homepage = "https://github.com/WiVRn/WiVRn/";
     changelog = "https://github.com/WiVRn/WiVRn/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       ImSapphire
       passivelemon
