From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbao: 2.6.5 -> 2.6.6
Date: Fri, 20 Nov 2026 00:09:39 +0000
Message-ID: <590677.patch.1a6f7a666bb6@nixpkgs.nixlore.dev>
In-Reply-To: <590677@nixpkgs.nixlore.dev>
References: <590677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590677/commits/1a6f7a666bb644f48f7c02b094307c154aced3e9
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openbao/openbao/releases/tag/v2.6.6

diff: https://github.com/openbao/openbao/compare/v2.6.5...v2.6.6

Not-cherry-picked-because: openbao 2.7.x on master is a breaking change
---
 pkgs/by-name/op/openbao/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/package.nix b/pkgs/by-name/op/openbao/package.nix
index 4fc4558b58ad..92e6f6ab23d1 100644
--- a/pkgs/by-name/op/openbao/package.nix
+++ b/pkgs/by-name/op/openbao/package.nix
@@ -14,16 +14,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "openbao";
-  version = "2.6.5";
+  version = "2.6.6";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3he42gk7A0jk8lSEaiHlIigh0x/xxlZHUu2QQvDxOeg=";
+    hash = "sha256-Dj8d3Ku2PDI+zKgv70SS3LBv43XifU+mqU0hTuvPmnw=";
   };
 
-  vendorHash = "sha256-uHJi6s3IAAqZ7q3Gu3BrJIIoJpnlPpbRcIzVZoccaHM=";
+  vendorHash = "sha256-m5FXBoliWqf46tkS4DIjsusBQNyGt8B3pqhdfJ+YpSo=";
 
   proxyVendor = true;
 
