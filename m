From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tsgolint: 7.0.2003 -> 7.0.2004
Date: Sun, 18 Oct 2026 08:04:29 +0000
Message-ID: <575521.patch.a014efb770f2@nixpkgs.nixlore.dev>
In-Reply-To: <575521@nixpkgs.nixlore.dev>
References: <575521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575521/commits/a014efb770f2ac557155445409a157713a983f6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsgolint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ts/tsgolint/package.nix b/pkgs/by-name/ts/tsgolint/package.nix
index dfbe838d9af0..0881bb6432fe 100644
--- a/pkgs/by-name/ts/tsgolint/package.nix
+++ b/pkgs/by-name/ts/tsgolint/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "tsgolint";
-  version = "7.0.2003";
+  version = "7.0.2004";
 
   src = fetchFromGitHub {
     owner = "oxc-project";
     repo = "tsgolint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Bux2WAskdj0jRWJyhRzcSv+L0hITl0RJUbdnsg04aCc=";
+    hash = "sha256-w6jT4aqKuxFO6Pnanyh3mBhMfynnTb68j1Lcr7S6Ci0=";
     fetchSubmodules = true;
   };
 
@@ -44,7 +44,7 @@ buildGoModule (finalAttrs: {
     '';
 
   proxyVendor = true;
-  vendorHash = "sha256-X+JPv4SLJXyF938H34ldDgK2XsuORbDxbWhJ0svYTAs=";
+  vendorHash = "sha256-hpKAZexYdxWh0h5e60jHUQ808xBt7XGuXQBs1ZYgdzw=";
 
   subPackages = [ "cmd/tsgolint" ];
 
