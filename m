From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ogen: 1.24.0 -> 1.27.0
Date: Sat, 14 Nov 2026 00:45:32 +0000
Message-ID: <587914.patch.c0d94c4eb902@nixpkgs.nixlore.dev>
In-Reply-To: <587914@nixpkgs.nixlore.dev>
References: <587914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587914/commits/c0d94c4eb9020b00c66337faf014c01fb70cd96d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/og/ogen/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/og/ogen/package.nix b/pkgs/by-name/og/ogen/package.nix
index 2c066f520265..f3365c6e0d8d 100644
--- a/pkgs/by-name/og/ogen/package.nix
+++ b/pkgs/by-name/og/ogen/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ogen";
-  version = "1.24.0";
+  version = "1.27.0";
 
   src = fetchFromGitHub {
     owner = "ogen-go";
     repo = "ogen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ytiUYD4mL+6kwZlhFAT/W9RnWro88PjKOlXquwEA4jE=";
+    hash = "sha256-tTyH0YkpBVWakNcax8HhJG9JHxSaVHHq7XZwG8Ka0s8=";
   };
 
-  vendorHash = "sha256-9wTMFs8pD79cqTHVZJP9wDxQxLC9T+1oMAuXmO9KZzo=";
+  vendorHash = "sha256-mYWPUH0QcuX8FCcoAH0zO380ubquSPcBHV290iMKhdY=";
 
   patches = [ ./modify-version-handling.patch ];
 
