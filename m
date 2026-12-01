From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-rabbitmq: 2.23.2 -> 2.23.3
Date: Tue, 01 Dec 2026 23:50:12 +0000
Message-ID: <596345.patch.109543c73b0f@nixpkgs.nixlore.dev>
In-Reply-To: <596345@nixpkgs.nixlore.dev>
References: <596345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596345/commits/109543c73b0f978236bc0d1c3a6cd58ebca32f83
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-rabbitmq/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubectl-rabbitmq/package.nix b/pkgs/by-name/ku/kubectl-rabbitmq/package.nix
index b5600eb8ee1f..3dde25c33f91 100644
--- a/pkgs/by-name/ku/kubectl-rabbitmq/package.nix
+++ b/pkgs/by-name/ku/kubectl-rabbitmq/package.nix
@@ -7,18 +7,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubectl-rabbitmq";
-  version = "2.23.2";
+  version = "2.23.3";
 
   src = fetchFromGitHub {
     owner = "rabbitmq";
     repo = "cluster-operator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f3Y2SWvKG6AKILG7IJfpDfzW2ZEWme/mhjUdcg5pCak=";
+    hash = "sha256-E+kc9PPPKeZqGtv9SZN/cuOE/a0P69FlNgF7m/F0zDs=";
   };
 
   modRoot = "kubectl-rabbitmq";
 
-  vendorHash = "sha256-uXMv37rVP0NZZx1fVCtmupd0FG3Ojshh2fAQ9T+VWmU=";
+  vendorHash = "sha256-6EJQ2niMxMdzYiHrRvsUSdvuJT9MyRhlsLEMpXPLcqI=";
 
   ldflags = [
     "-s"
