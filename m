From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] txtpbfmt: 0-unstable-2026-11-16 -> 0-unstable-2026-12-04
Date: Mon, 07 Dec 2026 12:39:07 +0000
Message-ID: <598747.patch.d9251d724ba3@nixpkgs.nixlore.dev>
In-Reply-To: <598747@nixpkgs.nixlore.dev>
References: <598747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598747/commits/d9251d724ba30e45e18b7731631dc1484375ca3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tx/txtpbfmt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tx/txtpbfmt/package.nix b/pkgs/by-name/tx/txtpbfmt/package.nix
index 616985f13da0..320fdc6bb914 100644
--- a/pkgs/by-name/tx/txtpbfmt/package.nix
+++ b/pkgs/by-name/tx/txtpbfmt/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule {
   pname = "txtpbfmt";
-  version = "0-unstable-2026-11-16";
+  version = "0-unstable-2026-12-04";
 
   src = fetchFromGitHub {
     owner = "protocolbuffers";
     repo = "txtpbfmt";
-    rev = "f6f26894e7692737e6cdcb6cd08c84c1a10664e1";
-    hash = "sha256-VwdARtSU2o2d/LJZfl/yxYGACzkGHc0gXvxyw3liQnc=";
+    rev = "c14cacc311d3414a9d8549b2cc894afbbe55a6e9";
+    hash = "sha256-Y5pFF9LwNxweAN0JVm/SJe2H6INgH4yM+1Z0Qtgpryc=";
   };
 
   vendorHash = "sha256-aeYa7a/oKH2dxXHRkkqyh7f04citRDGQxAaKQTJst4o=";
