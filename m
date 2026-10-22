From: "pinpox" <git@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ente-desktop: use electron_43
Date: Thu, 22 Oct 2026 10:08:36 +0000
Message-ID: <577268.patch.103297f46a8d@nixpkgs.nixlore.dev>
In-Reply-To: <577268@nixpkgs.nixlore.dev>
References: <577268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577268/commits/103297f46a8d842258843207e20e95af5d571123
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Electron 42 is EOL, see https://github.com/NixOS/nixpkgs/issues/576496
---
 pkgs/by-name/en/ente-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
index e172c3f548b8..7b4107420c78 100644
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
