From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] txtpbfmt: 0-unstable-2026-10-13 -> 0-unstable-2026-11-16
Date: Fri, 27 Nov 2026 13:11:10 +0000
Message-ID: <594089.patch.d14e1a17b7b2@nixpkgs.nixlore.dev>
In-Reply-To: <594089@nixpkgs.nixlore.dev>
References: <594089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594089/commits/d14e1a17b7b26c0a15f70652ae60e7a226d82557
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tx/txtpbfmt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tx/txtpbfmt/package.nix b/pkgs/by-name/tx/txtpbfmt/package.nix
index 71c3836ba823..616985f13da0 100644
--- a/pkgs/by-name/tx/txtpbfmt/package.nix
+++ b/pkgs/by-name/tx/txtpbfmt/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule {
   pname = "txtpbfmt";
-  version = "0-unstable-2026-10-13";
+  version = "0-unstable-2026-11-16";
 
   src = fetchFromGitHub {
     owner = "protocolbuffers";
     repo = "txtpbfmt";
-    rev = "7c8a61a7a736d9960cbc1142c7c0f6f4495dd323";
-    hash = "sha256-zisMN/RcMkv/GUkG4TLlC+5v9PLcnu/Wd6W3ZdlDXQw=";
+    rev = "f6f26894e7692737e6cdcb6cd08c84c1a10664e1";
+    hash = "sha256-VwdARtSU2o2d/LJZfl/yxYGACzkGHc0gXvxyw3liQnc=";
   };
 
   vendorHash = "sha256-aeYa7a/oKH2dxXHRkkqyh7f04citRDGQxAaKQTJst4o=";
