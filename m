From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] tantivy-go: 1.0.5 -> 1.0.6
Date: Sat, 21 Mar 2026 16:11:10 +0000
Message-ID: <501978.patch.740123530879@nixpkgs.nixlore.dev>
In-Reply-To: <501978@nixpkgs.nixlore.dev>
References: <501978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501978/commits/740123530879c706c629de01f491f65021fe7559
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 45733d4dbc86ab6e74b4aac57c22c5839d374da1)
---
 pkgs/by-name/ta/tantivy-go/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tantivy-go/package.nix b/pkgs/by-name/ta/tantivy-go/package.nix
index fc1661dc097f..57fbc0e70701 100644
--- a/pkgs/by-name/ta/tantivy-go/package.nix
+++ b/pkgs/by-name/ta/tantivy-go/package.nix
@@ -6,13 +6,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tantivy-go";
-  version = "1.0.5";
+  version = "1.0.6";
 
   src = fetchFromGitHub {
     owner = "anyproto";
     repo = "tantivy-go";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HZCCZXD0HLL9ojL3ZtUxhso3epAKYkemd7zEfD+/P4o=";
+    hash = "sha256-59RzOEC2bKDJSCvoRxRd1QNVRlHboewlO8ifAiVDqME=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/rust";
