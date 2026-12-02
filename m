From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-node-exporter: 1.12.1 -> 1.13.1
Date: Wed, 02 Dec 2026 02:35:04 +0000
Message-ID: <596380.patch.0e6974eba33c@nixpkgs.nixlore.dev>
In-Reply-To: <596380@nixpkgs.nixlore.dev>
References: <596380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596380/commits/0e6974eba33c8e536cf3e757111b30a92fd34a04
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7ce5db2d04c0e96b307ccd479f4036cd93fd329d)
---
 pkgs/by-name/pr/prometheus-node-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-node-exporter/package.nix b/pkgs/by-name/pr/prometheus-node-exporter/package.nix
index a450f93da895..b3762ae7aa0b 100644
--- a/pkgs/by-name/pr/prometheus-node-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-node-exporter/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "node_exporter";
-  version = "1.12.1";
+  version = "1.13.1";
 
   src = fetchFromGitHub {
     owner = "prometheus";
     repo = "node_exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-10sGJ4PkYMmr9mpYu22dw9zDbbDsCsHfG6Z7czaywAc=";
+    hash = "sha256-duuWzokkQ38sPj5I7MTFKaWKP/YZAkyhC0EIn5O41Es=";
   };
 
-  vendorHash = "sha256-WFRxkwMM9D612tLJjij+kwpcwhcl3KhR8xXxx43SC9o=";
+  vendorHash = "sha256-6NhxA/aQJT8t19+Pb21HL0TOTxU729bqGpmq3IO8IVQ=";
 
   # FIXME: tests fail due to read-only nix store
   doCheck = false;
