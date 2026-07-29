From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes-helmPlugins.helm-unittest: 1.1.1 -> 1.1.2
Date: Wed, 29 Jul 2026 04:31:41 +0000
Message-ID: <546957.patch.99bfae416763@nixpkgs.nixlore.dev>
In-Reply-To: <546957@nixpkgs.nixlore.dev>
References: <546957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546957/commits/99bfae416763ba65c1b173f3da035990c48b6d71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/helm/plugins/helm-unittest.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
index 08d653227f02..38c13aea37f3 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  version = "1.1.1";
+  version = "1.1.2";
 in
 buildGoModule (finalAttrs: {
   pname = "helm-unittest";
@@ -20,10 +20,10 @@ buildGoModule (finalAttrs: {
     owner = "helm-unittest";
     repo = "helm-unittest";
     tag = "v${version}";
-    hash = "sha256-oiTW8F0yo+kN943MI2mR5uEEYbMVxJx4RdEislJ3XSo=";
+    hash = "sha256-4555mm73Q5YMJ6k7fy86JyCXeSjJ/0fJkFS2o5HQsMA=";
   };
 
-  vendorHash = "sha256-4ckjM520MGYb64LbjYURe7AIScm4aGbj81rGKSSYaAo=";
+  vendorHash = "sha256-JjFhF/vaf39DYtcESV5N/wvjCFb2KrwU8rQXgZUwjrs=";
 
   postPatch = ''
     # Remove the install and upgrade hooks.
