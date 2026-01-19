From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xsm: Use the correct dependency name
Date: Mon, 19 Jan 2026 15:48:21 +0000
Message-ID: <481666.patch.7f234a5dc463@nixpkgs.nixlore.dev>
In-Reply-To: <481666@nixpkgs.nixlore.dev>
References: <481666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481666/commits/7f234a5dc4633787666ed662a4657504d299326b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xs/xsm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xs/xsm/package.nix b/pkgs/by-name/xs/xsm/package.nix
index a8bc165c4991..e79b84e9b6f0 100644
--- a/pkgs/by-name/xs/xsm/package.nix
+++ b/pkgs/by-name/xs/xsm/package.nix
@@ -15,7 +15,7 @@
   # run time dependencies
   iceauth,
   smproxy,
-  twm,
+  tab-window-manager,
   xterm,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeBinPath [
           iceauth
           smproxy
-          twm
+          tab-window-manager
           xterm
         ]
       }
