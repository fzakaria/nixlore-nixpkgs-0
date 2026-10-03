From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uzdoom: 5.0.2 -> 5.0.3
Date: Sat, 03 Oct 2026 21:58:21 +0000
Message-ID: <569976.patch.87a5b565f079@nixpkgs.nixlore.dev>
In-Reply-To: <569976@nixpkgs.nixlore.dev>
References: <569976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569976/commits/87a5b565f0799a2fd3f25da50a36406562bbb666
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uz/uzdoom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uz/uzdoom/package.nix b/pkgs/by-name/uz/uzdoom/package.nix
index f164db0d9839..e0ffd34ab2e8 100644
--- a/pkgs/by-name/uz/uzdoom/package.nix
+++ b/pkgs/by-name/uz/uzdoom/package.nix
@@ -26,7 +26,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uzdoom";
-  version = "5.0.2";
+  version = "5.0.3";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "UZDoom";
     repo = "UZDoom";
     tag = finalAttrs.version;
-    hash = "sha256-Py3RvUQnxesB9TVM/YA74TPQURcp+z8swoeBU5Tvi+M=";
+    hash = "sha256-0BWq/Og4E/yoaIYJLVSMVq1DkVP+UQFX7hjlKcGWGUs=";
   };
 
   outputs = [ "out" ] ++ lib.optionals stdenv.hostPlatform.isLinux [ "doc" ];
