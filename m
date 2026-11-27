From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus-compose: 1.4.0 -> 1.4.2
Date: Fri, 27 Nov 2026 03:50:49 +0000
Message-ID: <593957.patch.43c6c0b505cf@nixpkgs.nixlore.dev>
In-Reply-To: <593957@nixpkgs.nixlore.dev>
References: <593957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593957/commits/43c6c0b505cf53296c1d9308e2203c37d27bd0b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/incus-compose/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/incus-compose/package.nix b/pkgs/by-name/in/incus-compose/package.nix
index 9fbb5d35b33b..75665699b745 100644
--- a/pkgs/by-name/in/incus-compose/package.nix
+++ b/pkgs/by-name/in/incus-compose/package.nix
@@ -7,17 +7,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "incus-compose";
-  version = "1.4.0";
+  version = "1.4.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "lxc";
     repo = "incus-compose";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UX2WJ74uNeA+JUZhIG4tG+JkDyKTdKiCb102Iw6jp00=";
+    hash = "sha256-f+OO0g5Ol6QQBSkI8ksKHDrYkZG4311yGkqIjezGxNs=";
   };
 
-  vendorHash = "sha256-glp+hXrrM0rebMooDx0OauIp2RRKR4laDWv4uUivwnE=";
+  vendorHash = "sha256-HDVaLqOG5G3YyYpERHi5RKtmkmyI1AkqBEqshF6B3q4=";
 
   subPackages = [ "cmd/incus-compose" ];
 
