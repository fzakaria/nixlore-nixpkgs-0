From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picom-pijulius: 8.2-unstable-2025-06-22 -> 8.2-unstable-2025-08-25
Date: Mon, 01 Sep 2025 04:05:07 +0000
Message-ID: <439062.patch.65b4531fcd7a@nixpkgs.nixlore.dev>
In-Reply-To: <439062@nixpkgs.nixlore.dev>
References: <439062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439062/commits/65b4531fcd7a40f89f30ea8bac82b2ee153cd587
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picom-pijulius/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
index e83547c2aa2c..de91c084031c 100644
--- a/pkgs/by-name/pi/picom-pijulius/package.nix
+++ b/pkgs/by-name/pi/picom-pijulius/package.nix
@@ -8,13 +8,13 @@
 
 picom.overrideAttrs (previousAttrs: {
   pname = "picom-pijulius";
-  version = "8.2-unstable-2025-06-22";
+  version = "8.2-unstable-2025-08-25";
 
   src = fetchFromGitHub {
     owner = "pijulius";
     repo = "picom";
-    rev = "cd609d21fcc17d2935dc1c4e32bc77cd1ffe160f";
-    hash = "sha256-zh0oPyoM4phtZ2BedNVyPieIc6HWZrNS6DnEWzlTUy0=";
+    rev = "8efe4707c7bc4e0baccd51166ea8e0d08d96bd85";
+    hash = "sha256-KCK6/gmcs2VFd64veL9w27LWjCWoA7WT221dv89dGZc=";
   };
 
   dontVersionCheck = true;
