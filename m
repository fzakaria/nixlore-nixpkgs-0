From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes-helmPlugins.helm-unittest: 1.1.2 -> 1.2.1
Date: Tue, 06 Oct 2026 00:33:04 +0000
Message-ID: <570681.patch.42295f48b345@nixpkgs.nixlore.dev>
In-Reply-To: <570681@nixpkgs.nixlore.dev>
References: <570681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570681/commits/42295f48b345e3bb8784d71a391f65250f3225c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/helm/plugins/helm-unittest.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
index 38c13aea37f3..1ec964648532 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  version = "1.1.2";
+  version = "1.2.1";
 in
 buildGoModule (finalAttrs: {
   pname = "helm-unittest";
@@ -20,10 +20,10 @@ buildGoModule (finalAttrs: {
     owner = "helm-unittest";
     repo = "helm-unittest";
     tag = "v${version}";
-    hash = "sha256-4555mm73Q5YMJ6k7fy86JyCXeSjJ/0fJkFS2o5HQsMA=";
+    hash = "sha256-avYzgTieN8nQrsBxPFvtDauQGzm02w2mk9eEW0rLbBM=";
   };
 
-  vendorHash = "sha256-JjFhF/vaf39DYtcESV5N/wvjCFb2KrwU8rQXgZUwjrs=";
+  vendorHash = "sha256-GbA2axwZwsytfdquZ2EqmonCW9iqmpY6U4JERPZ/zlc=";
 
   postPatch = ''
     # Remove the install and upgrade hooks.
