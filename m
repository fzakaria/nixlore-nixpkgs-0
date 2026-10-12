From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinit: 2.2.0 -> 2.3.0
Date: Mon, 12 Oct 2026 06:25:49 +0000
Message-ID: <573078.patch.a9b0204fca2f@nixpkgs.nixlore.dev>
In-Reply-To: <573078@nixpkgs.nixlore.dev>
References: <573078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573078/commits/a9b0204fca2f853a2b42868b5b45620fad5017cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pinit/package.nix b/pkgs/by-name/pi/pinit/package.nix
index c0296b5239d7..a58189b59669 100644
--- a/pkgs/by-name/pi/pinit/package.nix
+++ b/pkgs/by-name/pi/pinit/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pinit";
-  version = "2.2.0";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "ryonakano";
     repo = "pinit";
     rev = finalAttrs.version;
-    hash = "sha256-v/GFgEStQPQxwnPiTCa8gSDj8jZqJkUqLRV/WfBx3Tc=";
+    hash = "sha256-zoznkyneJdy8ta0uv8nB7GC6Ya1sWbrnlRbaWi/qaPw=";
   };
 
   nativeBuildInputs = [
