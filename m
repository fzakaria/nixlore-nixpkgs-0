From: "Michael Stapelberg" <michael@stapelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] i3status: add stapelberg as maintainer
Date: Sun, 07 Sep 2025 12:34:48 +0000
Message-ID: <440920.patch.e83fe47da1a0@nixpkgs.nixlore.dev>
In-Reply-To: <440920@nixpkgs.nixlore.dev>
References: <440920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440920/commits/e83fe47da1a04a26d2db12bf1841fd43878f9e89
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote i3status and am using it (in NixOS) :)
---
 pkgs/applications/window-managers/i3/status.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/i3/status.nix b/pkgs/applications/window-managers/i3/status.nix
index 47eabbd83809..4e0d0eef6119 100644
--- a/pkgs/applications/window-managers/i3/status.nix
+++ b/pkgs/applications/window-managers/i3/status.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Generates a status line for i3bar, dzen2, xmobar or lemonbar";
     homepage = "https://i3wm.org";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ stapelberg ];
     license = lib.licenses.bsd3;
     platforms = lib.platforms.all;
     mainProgram = "i3status";
