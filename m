From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gorched: 1.6 -> 1.7
Date: Sun, 27 Jul 2025 04:00:22 +0000
Message-ID: <428758.patch.e7ca046e6a8e@nixpkgs.nixlore.dev>
In-Reply-To: <428758@nixpkgs.nixlore.dev>
References: <428758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428758/commits/e7ca046e6a8e5f530b0d7a1e3f208c3ad667c7de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gorched/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gorched/package.nix b/pkgs/by-name/go/gorched/package.nix
index 2ac768a5fa9b..ef499d1b8179 100644
--- a/pkgs/by-name/go/gorched/package.nix
+++ b/pkgs/by-name/go/gorched/package.nix
@@ -6,15 +6,15 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "gorched";
-  version = "1.6";
+  version = "1.7";
 
   src = fetchFromGitHub {
     owner = "zladovan";
     repo = "gorched";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cT6wkWUlz3ixv7Mu5143I5NxjfwhKQ6bLwrW3BwTtTQ=";
+    hash = "sha256-n4MKZqhgAIsgK9XPv2pF8mK0I4suSN02JkqY7Aj+LG0=";
   };
-  vendorHash = "sha256-9fucarQKltIxV8j8L+yQ6Fa7IRIhoQCNxcG21KYOpuw=";
+  vendorHash = "sha256-ohFj0jEHt0SV3pC9+mz+XAjOJ6MIBFY7CJf+G++r72U=";
 
   postPatch = ''
     mkdir ./cmd/gorched
