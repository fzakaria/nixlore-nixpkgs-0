From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes-helmPlugins.helm-unittest: 1.2.1 -> 1.3.0
Date: Thu, 03 Dec 2026 00:55:17 +0000
Message-ID: <596868.patch.f5816e156f70@nixpkgs.nixlore.dev>
In-Reply-To: <596868@nixpkgs.nixlore.dev>
References: <596868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596868/commits/f5816e156f7078852f520b4ae688511906ead316
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d7295f8c8ab2553937cbb957e3298851f727805)
---
 .../networking/cluster/helm/plugins/helm-unittest.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
index 1ec964648532..a0e001a0e1af 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  version = "1.2.1";
+  version = "1.3.0";
 in
 buildGoModule (finalAttrs: {
   pname = "helm-unittest";
@@ -20,10 +20,10 @@ buildGoModule (finalAttrs: {
     owner = "helm-unittest";
     repo = "helm-unittest";
     tag = "v${version}";
-    hash = "sha256-avYzgTieN8nQrsBxPFvtDauQGzm02w2mk9eEW0rLbBM=";
+    hash = "sha256-EI7XQiMfCcAkfCmpx1jn5DDdS7s/SxPE67VlLRk6F+8=";
   };
 
-  vendorHash = "sha256-GbA2axwZwsytfdquZ2EqmonCW9iqmpY6U4JERPZ/zlc=";
+  vendorHash = "sha256-agnqGIxV/flYInlsEbOe03SnX2x9Ghh7EfRt3GuMd1g=";
 
   postPatch = ''
     # Remove the install and upgrade hooks.
