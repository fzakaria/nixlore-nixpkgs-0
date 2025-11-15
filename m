From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mpd-notifiction: Add matthiasbeyer as maintainer
Date: Sat, 15 Nov 2025 19:04:40 +0000
Message-ID: <462013.patch.7da58ff2e661@nixpkgs.nixlore.dev>
In-Reply-To: <462013@nixpkgs.nixlore.dev>
References: <462013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462013/commits/7da58ff2e661c3bf0530b54cdb2a6f56fbb6f359
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/mp/mpd-notification/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpd-notification/package.nix b/pkgs/by-name/mp/mpd-notification/package.nix
index 1dcb84f8d8e2..1f7c4369c234 100644
--- a/pkgs/by-name/mp/mpd-notification/package.nix
+++ b/pkgs/by-name/mp/mpd-notification/package.nix
@@ -57,7 +57,10 @@ stdenv.mkDerivation rec {
     description = "Notifications for mpd";
     homepage = "https://github.com/eworm-de/mpd-notification";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ CaitlinDavitt ];
+    maintainers = with maintainers; [
+      CaitlinDavitt
+      matthiasbeyer
+    ];
     platforms = platforms.unix;
     mainProgram = "mpd-notification";
   };
