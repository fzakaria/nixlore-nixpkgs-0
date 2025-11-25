From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libxinerama: resolve license todo
Date: Tue, 25 Nov 2025 10:19:19 +0000
Message-ID: <464872.patch.98a85d16e17f@nixpkgs.nixlore.dev>
In-Reply-To: <464872@nixpkgs.nixlore.dev>
References: <464872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464872/commits/98a85d16e17fbf1cee816a597553a9b4f87102bc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

X11-no-permit-persons got accepted upstream:
https://github.com/spdx/license-list-XML/pull/2877

(cherry picked from commit 37a749b64acca6046a3b0d84493323fd0a77b620)
---
 pkgs/by-name/li/libxinerama/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libxinerama/package.nix b/pkgs/by-name/li/libxinerama/package.nix
index 8708e49b3dec..824fc9e937d6 100644
--- a/pkgs/by-name/li/libxinerama/package.nix
+++ b/pkgs/by-name/li/libxinerama/package.nix
@@ -57,10 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = with lib.licenses; [
       mit
       mitOpenGroup
-      # TODO: change this to a new license depending on if this
-      # https://github.com/spdx/license-list-XML/issues/2831
-      # actually creates a new license or just new markup for X11
-      x11
+      x11NoPermitPersons
     ];
     maintainers = [ ];
     pkgConfigModules = [ "xinerama" ];
