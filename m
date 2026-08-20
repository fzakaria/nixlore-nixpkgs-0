From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mox: 0.0.15 -> 0.0.17
Date: Thu, 20 Aug 2026 23:22:41 +0000
Message-ID: <554864.patch.f9663f4148cc@nixpkgs.nixlore.dev>
In-Reply-To: <554864@nixpkgs.nixlore.dev>
References: <554864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554864/commits/f9663f4148cc4daa73dd8c2db1e783889cb21bff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mox/package.nix b/pkgs/by-name/mo/mox/package.nix
index fe69e21852f5..f00d573adda2 100644
--- a/pkgs/by-name/mo/mox/package.nix
+++ b/pkgs/by-name/mo/mox/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "mox";
-  version = "0.0.15";
+  version = "0.0.17";
 
   src = fetchFromGitHub {
     owner = "mjl-";
     repo = "mox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-apIV+nClXTUbmCssnvgG9UwpTNTHTe6FgLCxp14/s0A=";
+    hash = "sha256-9zStO4bxiPUtL7e6h1Z/yDDALgYcIGI0CGoOQUok8Vc=";
   };
 
   # set the version during buildtime
