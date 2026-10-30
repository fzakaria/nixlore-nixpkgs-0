From: "pinpox" <git@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] ente-desktop: use electron_43
Date: Fri, 30 Oct 2026 23:31:14 +0000
Message-ID: <581187.patch.98ed670974da@nixpkgs.nixlore.dev>
In-Reply-To: <581187@nixpkgs.nixlore.dev>
References: <581187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581187/commits/98ed670974da6bf016508e593b268ceece21364c
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Electron 42 is EOL, see https://github.com/NixOS/nixpkgs/issues/576496

(cherry picked from commit 103297f46a8d842258843207e20e95af5d571123)
---
 pkgs/by-name/en/ente-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
index 500309c2f3bf..1965d054f6eb 100644
--- a/pkgs/by-name/en/ente-desktop/package.nix
+++ b/pkgs/by-name/en/ente-desktop/package.nix
@@ -10,7 +10,7 @@
   makeDesktopItem,
   rustPlatform,
 
-  electron_42,
+  electron_43,
   ente-web,
   ffmpeg,
   imagemagick,
@@ -38,7 +38,7 @@ let
     hash = "sha256-H6ac1xcoQsxftREukIHpcYc8lFxnvmyxS9xNcr8H3/U=";
   };
 
-  electron = electron_42;
+  electron = electron_43;
 
   resourcesDir =
     if stdenv.hostPlatform.isDarwin then
