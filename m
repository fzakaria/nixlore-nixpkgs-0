From: "Ali K. Hamze" <6139089+alikhamze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Cherry pick 5506449838d522a39a08636e287778e30d0f0de1
Date: Mon, 17 Aug 2026 04:13:04 +0000
Message-ID: <553517.patch.893cffdfba36@nixpkgs.nixlore.dev>
In-Reply-To: <553517@nixpkgs.nixlore.dev>
References: <553517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553517/commits/893cffdfba36c72aace391e4cc67d864ae25ca20
X-GitHub-Login: alikhamze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picard/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index cac8e2bd6906..ddcb9c1ec4a9 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -16,7 +16,7 @@
 }:
 
 let
-  # A few more tests fail with python314Pacakges, indicating the code isn't
+  # A few more tests fail with python314Packages, indicating the code isn't
   # ready for it yet.
   pythonPackages = python313Packages;
   pyqt5 = if enablePlayback then pythonPackages.pyqt5-multimedia else pythonPackages.pyqt5;
