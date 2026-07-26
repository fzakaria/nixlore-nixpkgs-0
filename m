From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raspi-utils: 0-unstable-2026-07-08 -> 0-unstable-2026-07-24
Date: Sun, 26 Jul 2026 00:58:26 +0000
Message-ID: <545809.patch.6e527fbf3f9f@nixpkgs.nixlore.dev>
In-Reply-To: <545809@nixpkgs.nixlore.dev>
References: <545809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545809/commits/6e527fbf3f9fe1ba1e72cbbb2ac2dc494940451e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raspi-utils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/raspi-utils/package.nix b/pkgs/by-name/ra/raspi-utils/package.nix
index f24a1c0186ab..0e3467dcf1ae 100644
--- a/pkgs/by-name/ra/raspi-utils/package.nix
+++ b/pkgs/by-name/ra/raspi-utils/package.nix
@@ -42,13 +42,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "raspi-utils";
-  version = "0-unstable-2026-07-08";
+  version = "0-unstable-2026-07-24";
 
   src = fetchFromGitHub {
     owner = "raspberrypi";
     repo = "utils";
-    rev = "5edd399260b5081f9c1c96fc7f369b920d6732d1";
-    hash = "sha256-qxwASdmEH47oCjuPtboWuUkcNsw5j6eCSsWrNejpIMU=";
+    rev = "292dbe7e35296e556d839a0b9ae2ca957ac8c961";
+    hash = "sha256-8F4dJDsYqiJWBYqfVHKPpYgATQQM5QohcxhtJ7EQH3o=";
   };
 
   __structuredAttrs = true;
