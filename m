From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] listenbrainz-mpd: 2.5.1 -> 2.6.0
Date: Sat, 29 Aug 2026 23:47:43 +0000
Message-ID: <557846.patch.b0522fbf80e3@nixpkgs.nixlore.dev>
In-Reply-To: <557846@nixpkgs.nixlore.dev>
References: <557846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557846/commits/b0522fbf80e3c61dcf8b7925bf6cb96d69239ac7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/listenbrainz-mpd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/listenbrainz-mpd/package.nix b/pkgs/by-name/li/listenbrainz-mpd/package.nix
index 2351a7809ae6..e00bcb384566 100644
--- a/pkgs/by-name/li/listenbrainz-mpd/package.nix
+++ b/pkgs/by-name/li/listenbrainz-mpd/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "listenbrainz-mpd";
-  version = "2.5.1";
+  version = "2.6.0";
 
   src = fetchFromCodeberg {
     owner = "elomatreb";
     repo = "listenbrainz-mpd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-087+l3calge6hKu3h84C98mIpW6qFAZwRMe4lkQCU4o=";
+    hash = "sha256-hrQihozxUie3hq980axioMVABAW0grx27/jAefgfqxM=";
   };
 
-  cargoHash = "sha256-SxXEathWAGqdgeJmIn5h9Zvv7Z3DGXa4htkODf/ANRQ=";
+  cargoHash = "sha256-9ftZusoJEvInOEaWIzm6KskJKN6KUMSVP9jNOA0GBvA=";
 
   nativeBuildInputs = [
     pkg-config
