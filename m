From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goperf: 0-unstable-2025-07-10 -> 0-unstable-2025-08-13
Date: Sat, 16 Aug 2025 00:52:18 +0000
Message-ID: <434112.patch.64ba3f902dcf@nixpkgs.nixlore.dev>
In-Reply-To: <434112@nixpkgs.nixlore.dev>
References: <434112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434112/commits/64ba3f902dcf3b91be240ea6b73347002b5aae2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goperf/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/goperf/package.nix b/pkgs/by-name/go/goperf/package.nix
index a4de4af4c403..4d39109d82ff 100644
--- a/pkgs/by-name/go/goperf/package.nix
+++ b/pkgs/by-name/go/goperf/package.nix
@@ -9,15 +9,15 @@
 
 buildGoModule rec {
   pname = "goperf";
-  version = "0-unstable-2025-07-10";
+  version = "0-unstable-2025-08-13";
 
   src = fetchgit {
     url = "https://go.googlesource.com/perf";
-    rev = "7b7c2de18447122afb45241f2ca525b4dd19df7b";
-    hash = "sha256-WUoInX/Wuq5TnDcCJWnPQtdX+2dIAFKTQdBDZyw8Z9Q=";
+    rev = "2f7363a06fe1e84314f47158b693ef982b0c2255";
+    hash = "sha256-Qn8kIIPJp+40FEUzkY9JvEC4bailFdmYLg95skHwgIw=";
   };
 
-  vendorHash = "sha256-wAHri6Tj+vDJ0vCvRngK+mdXG5tU5WVeni54gA26nDQ=";
+  vendorHash = "sha256-tJ5UcYkjPN4JKteBwednG1ZFYIl4lxvEq6qygpR4jv0=";
 
   passthru.updateScript = writeShellScript "update-goperf" ''
     export UPDATE_NIX_ATTR_PATH=goperf
