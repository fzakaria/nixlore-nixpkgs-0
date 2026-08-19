From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: 0.13.0-unstable-2026-05-09 -> 0.13.0-unstable-2026-08-18
Date: Wed, 19 Aug 2026 17:55:02 +0000
Message-ID: <554388.patch.f3cc6113e3ea@nixpkgs.nixlore.dev>
In-Reply-To: <554388@nixpkgs.nixlore.dev>
References: <554388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554388/commits/f3cc6113e3ea2f76f47a43f9355bb54168971e75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index f7cc92081c35..f7dc705d40bd 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "klipper";
-  version = "0.13.0-unstable-2026-05-09";
+  version = "0.13.0-unstable-2026-08-18";
 
   src = fetchFromGitHub {
     owner = "Klipper3d";
     repo = "klipper";
-    rev = "4767a8ed97c57e4bb2ecf60fd72e345f58dfa3fc";
-    sha256 = "sha256-ZwPy1Et0ftCX8haogRSOUm1et2pvYZxvdsuM74acu6Q=";
+    rev = "60fc7aa67a8da9abb43a2bad825d4992294ebf3f";
+    sha256 = "sha256-qs60qBwlD7A0xneNzeNcKfWc8II5rG2oj+tvuhn/aWw=";
   };
 
   sourceRoot = "${src.name}/klippy";
