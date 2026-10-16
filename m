From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] godevccu: 0.9.0 -> 0.10.1
Date: Fri, 16 Oct 2026 17:48:43 +0000
Message-ID: <574921.patch.67c04c305cfa@nixpkgs.nixlore.dev>
In-Reply-To: <574921@nixpkgs.nixlore.dev>
References: <574921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574921/commits/67c04c305cfa875273fb36a077c0ebcbee56e3c2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/godevccu/compare/v0.9.0...v0.10.1

Changelog: https://github.com/SukramJ/godevccu/blob/v0.10.1/CHANGELOG.md
---
 pkgs/by-name/go/godevccu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/godevccu/package.nix b/pkgs/by-name/go/godevccu/package.nix
index a4f50abcbe7e..4fe158a46b75 100644
--- a/pkgs/by-name/go/godevccu/package.nix
+++ b/pkgs/by-name/go/godevccu/package.nix
@@ -7,14 +7,14 @@
 
 buildGo127Module (finalAttrs: {
   pname = "godevccu";
-  version = "0.9.0";
+  version = "0.10.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "godevccu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lf7xCnUIUTsh23S5LYvyD4QxZ3VmpJsCDlog5dhOuYs=";
+    hash = "sha256-S+hcvHnXoDRDUyLveSKbH/qaLs/+P7SradDextLcHZE=";
   };
 
   vendorHash = null;
