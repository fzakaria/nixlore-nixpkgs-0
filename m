From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reproxy: 1.7.1 -> 1.7.2
Date: Wed, 28 Oct 2026 02:49:15 +0000
Message-ID: <579902.patch.4f250daec14a@nixpkgs.nixlore.dev>
In-Reply-To: <579902@nixpkgs.nixlore.dev>
References: <579902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579902/commits/4f250daec14aa626a366f0bfd13766dca296915b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reproxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reproxy/package.nix b/pkgs/by-name/re/reproxy/package.nix
index df2bbe3a4351..60830f07f257 100644
--- a/pkgs/by-name/re/reproxy/package.nix
+++ b/pkgs/by-name/re/reproxy/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "reproxy";
-  version = "1.7.1";
+  version = "1.7.2";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "umputun";
     repo = "reproxy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BTXe6xdEjeTQmKNcQ3g+bB7gU0tEvQQibLFBml4nBwg=";
+    hash = "sha256-GIvOiszOrdUCOWT6QZT7Dak5x0B84gaJtf9K/7CwxIo=";
   };
 
   vendorHash = null;
