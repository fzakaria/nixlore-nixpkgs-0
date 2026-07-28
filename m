From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reticulum-group-chat: 1.12.0 -> 1.15.0
Date: Tue, 28 Jul 2026 05:36:52 +0000
Message-ID: <546555.patch.152deaec9752@nixpkgs.nixlore.dev>
In-Reply-To: <546555@nixpkgs.nixlore.dev>
References: <546555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546555/commits/152deaec97525ec8426d276690af73040bd06965
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/thatSFguy/reticulum-group-chat/compare/v1.12.0...v1.15.0

Changelog: https://github.com/thatSFguy/reticulum-group-chat/releases/tag/v1.15.0
---
 pkgs/by-name/re/reticulum-group-chat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reticulum-group-chat/package.nix b/pkgs/by-name/re/reticulum-group-chat/package.nix
index 7a1bd40a5a64..eb5ccd9d61d4 100644
--- a/pkgs/by-name/re/reticulum-group-chat/package.nix
+++ b/pkgs/by-name/re/reticulum-group-chat/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "reticulum-group-chat";
-  version = "1.12.0";
+  version = "1.15.0";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "thatSFguy";
     repo = "reticulum-group-chat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9v9dUVkoq9lcgM9NCxfRx+4rExiqtCavxx2Pq13os4k=";
+    hash = "sha256-Oc7QidFYgeE3YDH0y6mSfEfCkIx/uzxauqO47s/IU0I=";
   };
 
   vendorHash = "sha256-qMmEi7OYv2xzYOoeBWQ0omeIrcTyhxylw2qvv9kd9dk=";
