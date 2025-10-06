From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pattypan: unbreak
Date: Mon, 06 Oct 2025 21:09:55 +0000
Message-ID: <449257.patch.65daf17219a9@nixpkgs.nixlore.dev>
In-Reply-To: <449257@nixpkgs.nixlore.dev>
References: <449257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449257/commits/65daf17219a9467b758c56a7c8516ea22935ba33
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was broken by #443954
---
 pkgs/by-name/pa/pattypan/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/pattypan/package.nix b/pkgs/by-name/pa/pattypan/package.nix
index 7145f56a9289..bc2e164a8ea9 100644
--- a/pkgs/by-name/pa/pattypan/package.nix
+++ b/pkgs/by-name/pa/pattypan/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     ant
-    jdk
+    jdk'
     makeWrapper
     wrapGAppsHook3
     copyDesktopItems
