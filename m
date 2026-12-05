From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbomit: 0.3.0 -> 0.3.1
Date: Sat, 05 Dec 2026 11:34:12 +0000
Message-ID: <597899.patch.7ec6af6a360d@nixpkgs.nixlore.dev>
In-Reply-To: <597899@nixpkgs.nixlore.dev>
References: <597899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597899/commits/7ec6af6a360d4e226d93197f76cf1e6a45aea613
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbomit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sb/sbomit/package.nix b/pkgs/by-name/sb/sbomit/package.nix
index d5c6f09efd1a..dc2d55df52d9 100644
--- a/pkgs/by-name/sb/sbomit/package.nix
+++ b/pkgs/by-name/sb/sbomit/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "sbomit";
-  version = "0.3.0";
+  version = "0.3.1";
 
   __structuredAttrs = true;
 
@@ -15,7 +15,7 @@ buildGoModule (finalAttrs: {
     owner = "SBOMit";
     repo = "sbomit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l7lqe4yoOiu0g1d6a9b3hPVcqYLyJv6e0h3+ZLgudFg=";
+    hash = "sha256-ZKVPYzSzsw8BNX9HUJtqcN3px30aNo8Ai9/f1JX0lZ0=";
   };
 
   vendorHash = "sha256-R3WBmmoh+YJMJlo+OgSXU50YcEfLQWAxkBYHPAT3NZM=";
