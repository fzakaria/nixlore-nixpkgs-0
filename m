From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttfb: 1.15.0 -> 2.0.0
Date: Wed, 07 Oct 2026 13:36:17 +0000
Message-ID: <571320.patch.c1cf6dbe775e@nixpkgs.nixlore.dev>
In-Reply-To: <571320@nixpkgs.nixlore.dev>
References: <571320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571320/commits/c1cf6dbe775e6f1661143a82ec93f58e9266a8f2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9aeca7b3ab74618cf77236e31fb356ce0453100d)
---
 pkgs/by-name/tt/ttfb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tt/ttfb/package.nix b/pkgs/by-name/tt/ttfb/package.nix
index 2ae7d6ccf528..9a90a94cdeca 100644
--- a/pkgs/by-name/tt/ttfb/package.nix
+++ b/pkgs/by-name/tt/ttfb/package.nix
@@ -6,14 +6,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ttfb";
-  version = "1.15.0";
+  version = "2.0.0";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-OOVqCWeF5cHMweEGWYIiWWWsw1QlNDFgnia05Qxo7uo=";
+    hash = "sha256-9iuDGnUB0Oi2yZQ8zDjLSXGUbLfRP+glkJLxrDgPnpQ=";
   };
 
-  cargoHash = "sha256-4Nsg5/66enMgAfPrUQHuhOTTwG2OWyyvKMHIhPnlHko=";
+  cargoHash = "sha256-8CIXk7OvSRmtWP/P5teJLSW9tBPHIyhW2A/NjCC6lTo=";
 
   # The bin feature activates all dependencies of the binary. Otherwise,
   # only the library is build.
