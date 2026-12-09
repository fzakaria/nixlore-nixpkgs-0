From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argo-rollouts: 1.10.2 -> 1.11.0
Date: Wed, 09 Dec 2026 12:16:54 +0000
Message-ID: <599799.patch.86327fe73dbe@nixpkgs.nixlore.dev>
In-Reply-To: <599799@nixpkgs.nixlore.dev>
References: <599799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599799/commits/86327fe73dbed52551dc38fb1ad484f47a9a0072
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argo-rollouts/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/argo-rollouts/package.nix b/pkgs/by-name/ar/argo-rollouts/package.nix
index 29f92f11ea25..4b691ded1e5d 100644
--- a/pkgs/by-name/ar/argo-rollouts/package.nix
+++ b/pkgs/by-name/ar/argo-rollouts/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "argo-rollouts";
-  version = "1.10.2";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "argoproj";
     repo = "argo-rollouts";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-UUpJFkEBg+Ue8+i7ygd82Jl5ILB6bh7OTtEZw/T2XA8=";
+    sha256 = "sha256-pj6vacsOwyJIejpFIphNkeOdyfQLwpndnIgcAaA1jzw=";
   };
 
-  vendorHash = "sha256-UccmVVb640CnhmByMc/pB+RyYoDdgBX88U3zhcQ/jpg=";
+  vendorHash = "sha256-0BzrO/eECJS+pfEVhTCxuexiOuqsaYVcC4/wMAeYVTw=";
 
   # Disable tests since some test fail because of missing test data
   doCheck = false;
