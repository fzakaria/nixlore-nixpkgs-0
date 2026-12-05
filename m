From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wgpu-utils: 30.0.2 -> 31.0.1
Date: Sat, 05 Dec 2026 09:38:37 +0000
Message-ID: <597864.patch.173ca01271cf@nixpkgs.nixlore.dev>
In-Reply-To: <597864@nixpkgs.nixlore.dev>
References: <597864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597864/commits/173ca01271cf33c8aa3a4acb99c86bba54fb505e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wg/wgpu-utils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wg/wgpu-utils/package.nix b/pkgs/by-name/wg/wgpu-utils/package.nix
index 50c131fa40c1..525cc045cf17 100644
--- a/pkgs/by-name/wg/wgpu-utils/package.nix
+++ b/pkgs/by-name/wg/wgpu-utils/package.nix
@@ -12,19 +12,19 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wgpu-utils";
-  version = "30.0.2";
+  version = "31.0.1";
 
   src = fetchFromGitHub {
     owner = "gfx-rs";
     repo = "wgpu";
     tag = "wgpu-v${finalAttrs.version}";
-    hash = "sha256-lFC9KoIPDdMEn8NbnEgv5B+BvWEGGi5osOdKS5Sjugo=";
+    hash = "sha256-GefudDVQ009+Q0wq5f1b8o0e3tTGGFIVbYsphf59aL8=";
   };
 
   # cargo-auditable fails on wgpu's dep:-based feature wiring.
   auditable = false;
 
-  cargoHash = "sha256-+P1UdDVdZVktPi0EBZdmiXiW/swhWgeiV3RCyQ0F684=";
+  cargoHash = "sha256-9ALZ76ixVjn/HdcryIBmt58IOCPW0u6ORjVJZmSuxs8=";
 
   nativeBuildInputs = [
     pkg-config
