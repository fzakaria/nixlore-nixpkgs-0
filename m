From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] godevccu: 0.10.1 -> 0.11.0
Date: Sun, 29 Nov 2026 22:44:40 +0000
Message-ID: <595263.patch.81e30658cd33@nixpkgs.nixlore.dev>
In-Reply-To: <595263@nixpkgs.nixlore.dev>
References: <595263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595263/commits/81e30658cd337aeb7f8fa692e658631c124684d5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/godevccu/compare/v0.10.1...v0.11.0

Changelog: https://github.com/SukramJ/godevccu/blob/v0.11.0/CHANGELOG.md
---
 pkgs/by-name/go/godevccu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/godevccu/package.nix b/pkgs/by-name/go/godevccu/package.nix
index 4fe158a46b75..9dbc18299ca1 100644
--- a/pkgs/by-name/go/godevccu/package.nix
+++ b/pkgs/by-name/go/godevccu/package.nix
@@ -7,14 +7,14 @@
 
 buildGo127Module (finalAttrs: {
   pname = "godevccu";
-  version = "0.10.1";
+  version = "0.11.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "godevccu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S+hcvHnXoDRDUyLveSKbH/qaLs/+P7SradDextLcHZE=";
+    hash = "sha256-xVWKnE1YbF99/XgsCnqWK4HNfm6YJgc09M/kZLVxhqk=";
   };
 
   vendorHash = null;
