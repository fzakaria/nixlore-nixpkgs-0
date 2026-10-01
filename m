From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rlottie: 0.2-unstable-2026-09-11 -> 0.2-unstable-2026-10-01
Date: Thu, 01 Oct 2026 01:28:05 +0000
Message-ID: <568846.patch.218ecd5b6675@nixpkgs.nixlore.dev>
In-Reply-To: <568846@nixpkgs.nixlore.dev>
References: <568846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568846/commits/218ecd5b6675df2cf566432959db3be6c3da279b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rl/rlottie/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rl/rlottie/package.nix b/pkgs/by-name/rl/rlottie/package.nix
index fb0031f3a7a2..d5768270efbd 100644
--- a/pkgs/by-name/rl/rlottie/package.nix
+++ b/pkgs/by-name/rl/rlottie/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "rlottie";
-  version = "0.2-unstable-2026-09-11";
+  version = "0.2-unstable-2026-10-01";
 
   src = fetchFromGitHub {
     owner = "Samsung";
     repo = "rlottie";
-    rev = "683bbaa39dd0d366cf6b4bc300b4dfbee677ea6b";
-    hash = "sha256-4XP/bqMWgJW/XbR0rb8N3U5YMpXhwaQ6oQG9+7Jw5bs=";
+    rev = "ea06d2f29ba01b8d06c00a838d107f5e484ae59b";
+    hash = "sha256-p4UUPpH35XTXwlnWJAwtRxfP2DkxlvWEQBxZpt2YMlE=";
   };
 
   nativeBuildInputs = [
