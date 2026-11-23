From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxicloud: 0.10.0 -> 0.10.1
Date: Mon, 23 Nov 2026 11:49:30 +0000
Message-ID: <592088.patch.86eb832e3562@nixpkgs.nixlore.dev>
In-Reply-To: <592088@nixpkgs.nixlore.dev>
References: <592088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592088/commits/86eb832e35626699cd931ceb046c8a327717e378
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxicloud/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ox/oxicloud/package.nix b/pkgs/by-name/ox/oxicloud/package.nix
index 9ee2af94349e..f2335b7f3ae1 100644
--- a/pkgs/by-name/ox/oxicloud/package.nix
+++ b/pkgs/by-name/ox/oxicloud/package.nix
@@ -12,7 +12,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oxicloud";
-  version = "0.10.0";
+  version = "0.10.1";
 
   __structuredAttrs = true;
 
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "AtalayaLabs";
     repo = "OxiCloud";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XTZm/uazuRvgwmzD3tg6iC2OlBxJIfFof3NUrjRXYxA=";
+    hash = "sha256-o0MF4Jaoe7FFNaPsaJUCNglwk1y2MpmeGpzKHHs8AGY=";
   };
 
-  cargoHash = "sha256-4ydOabvaY+bm8Dp5NIpRSnX4ss81rGzOzkmiuS2whEU=";
+  cargoHash = "sha256-AS8DZ1cV11nVRgFKqQieXf3m4Qh+6Hq+PxGS9Ggbv3M=";
 
   nativeBuildInputs = [
     pkg-config
