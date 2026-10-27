From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picom-pijulius: 8.2-unstable-2026-09-22 -> 8.2-unstable-2026-10-26
Date: Tue, 27 Oct 2026 11:14:32 +0000
Message-ID: <579626.patch.63ae0cb960d1@nixpkgs.nixlore.dev>
In-Reply-To: <579626@nixpkgs.nixlore.dev>
References: <579626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579626/commits/63ae0cb960d11302d8ab16819ea4c6e3d5a0bf8f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picom-pijulius/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
index e4babb9a7c3d..1264590bbac2 100644
--- a/pkgs/by-name/pi/picom-pijulius/package.nix
+++ b/pkgs/by-name/pi/picom-pijulius/package.nix
@@ -8,13 +8,13 @@
 
 picom.overrideAttrs (previousAttrs: {
   pname = "picom-pijulius";
-  version = "8.2-unstable-2026-09-22";
+  version = "8.2-unstable-2026-10-26";
 
   src = fetchFromGitHub {
     owner = "pijulius";
     repo = "picom";
-    rev = "a719ef3a40a2d70f3fc23e8dd055ef312b37f5db";
-    hash = "sha256-YhzrwqJFhvwI9aAVYzlcXAUkI5kKHBXzbLtvIP4s1Go=";
+    rev = "a83db87a09447705e7f3006e865b9056a7a300e5";
+    hash = "sha256-2Xr0wScLkU97H/nOEo80i4qfBD9wm89SRnlFhEVi1XQ=";
   };
 
   dontVersionCheck = true;
