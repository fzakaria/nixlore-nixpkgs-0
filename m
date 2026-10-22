From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] ivpn: 3.15.13 -> 3.15.15
Date: Thu, 22 Oct 2026 22:07:27 +0000
Message-ID: <577550.patch.fa0db12980a8@nixpkgs.nixlore.dev>
In-Reply-To: <577550@nixpkgs.nixlore.dev>
References: <577550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577550/commits/fa0db12980a82082ef291fcd09a5a6ed50e672cb
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 777013cdd75acb4792a04c820ec6e18ef5123c41)
---
 pkgs/by-name/iv/ivpn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/iv/ivpn/package.nix b/pkgs/by-name/iv/ivpn/package.nix
index bd802836e0cc..2a82ecc0e237 100644
--- a/pkgs/by-name/iv/ivpn/package.nix
+++ b/pkgs/by-name/iv/ivpn/package.nix
@@ -7,7 +7,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "ivpn";
-  version = "3.15.13";
+  version = "3.15.15";
 
   buildInputs = [ wirelesstools ];
 
@@ -15,7 +15,7 @@ buildGoModule (finalAttrs: {
     owner = "ivpn";
     repo = "desktop-app";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F5MhJ09ioqL4Xf4r2cdXUKmkK8ebj/qRFWfxKuodH3k=";
+    hash = "sha256-CQOmVVTegOZVwWjGzSek6BehdJCQ5ddOR6M9seWqZRw=";
   };
 
   __structuredAttrs = true;
