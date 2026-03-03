From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] mousepad: 0.6.5 -> 0.7.0
Date: Tue, 03 Mar 2026 12:09:40 +0000
Message-ID: <496192.patch.530c9058ba4b@nixpkgs.nixlore.dev>
In-Reply-To: <496192@nixpkgs.nixlore.dev>
References: <496192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496192/commits/530c9058ba4b1fd734014b9fc3f5d6609770154c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/mousepad/-/compare/mousepad-0.6.5...mousepad-0.7.0
---
 pkgs/by-name/mo/mousepad/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mousepad/package.nix b/pkgs/by-name/mo/mousepad/package.nix
index f9e7c5f6edb9..b4e15267aab4 100644
--- a/pkgs/by-name/mo/mousepad/package.nix
+++ b/pkgs/by-name/mo/mousepad/package.nix
@@ -19,14 +19,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mousepad";
-  version = "0.6.5";
+  version = "0.7.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "apps";
     repo = "mousepad";
     tag = "mousepad-${finalAttrs.version}";
-    hash = "sha256-5ywpQY4KUnjFCLSAXQo3huzZf94YHK9SLmkkNtfx4Ho=";
+    hash = "sha256-zoPzMqXfY3ir8MOYXTr+ZNmxISdMgKQEWwIgsVD9oMw=";
   };
 
   strictDeps = true;
