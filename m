From: "Sean Borg" <sean@seanborg.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mediaelch: add WrapGAppsHooks3
Date: Mon, 31 Aug 2026 10:24:06 +0000
Message-ID: <558342.patch.54599567d386@nixpkgs.nixlore.dev>
In-Reply-To: <558342@nixpkgs.nixlore.dev>
References: <558342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558342/commits/54599567d386c8903be2e9c8e96827f4abfcf816
X-GitHub-Login: seam345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediaelch/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/me/mediaelch/package.nix b/pkgs/by-name/me/mediaelch/package.nix
index e9e30dc6f788..f8c9b8cf1d30 100644
--- a/pkgs/by-name/me/mediaelch/package.nix
+++ b/pkgs/by-name/me/mediaelch/package.nix
@@ -14,6 +14,8 @@
   qt6Packages,
 
   qtVersion ? 6,
+
+  wrapGAppsHook3,
 }:
 
 let
@@ -53,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     qt'.qttools
     qt'.wrapQtAppsHook
+    wrapGAppsHook3
   ];
 
   buildInputs = [
