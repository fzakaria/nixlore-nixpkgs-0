From: "Jo Turk" <git@joturk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libdatachannel: add joturk as maintainer
Date: Mon, 02 Nov 2026 02:30:22 +0000
Message-ID: <582054.patch.180b2e63a34d@nixpkgs.nixlore.dev>
In-Reply-To: <582054@nixpkgs.nixlore.dev>
References: <582054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582054/commits/180b2e63a34de114c346f31b19b9ffebfff586d4
X-GitHub-Login: JoTurk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdatachannel/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libdatachannel/package.nix b/pkgs/by-name/li/libdatachannel/package.nix
index b356fa9334c8..64abf7d69d41 100644
--- a/pkgs/by-name/li/libdatachannel/package.nix
+++ b/pkgs/by-name/li/libdatachannel/package.nix
@@ -60,7 +60,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "C/C++ WebRTC network library featuring Data Channels, Media Transport, and WebSockets";
     homepage = "https://libdatachannel.org/";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ erdnaxe ];
+    maintainers = with lib.maintainers; [
+      erdnaxe
+      joturk
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
