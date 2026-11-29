From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helm-ls: 0.5.4 -> 0.5.5
Date: Sun, 29 Nov 2026 18:38:44 +0000
Message-ID: <595166.patch.517197e5115f@nixpkgs.nixlore.dev>
In-Reply-To: <595166@nixpkgs.nixlore.dev>
References: <595166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595166/commits/517197e5115fde1c62af2bac63c4a7bd9d41dfc5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helm-ls/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/helm-ls/package.nix b/pkgs/by-name/he/helm-ls/package.nix
index 0d5d179261f1..c71bfbb22ba9 100644
--- a/pkgs/by-name/he/helm-ls/package.nix
+++ b/pkgs/by-name/he/helm-ls/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "helm-ls";
-  version = "0.5.4";
+  version = "0.5.5";
 
   src = fetchFromGitHub {
     owner = "mrjosh";
     repo = "helm-ls";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-4M2o/M8mnO+9QwsjsGahY3i/pwtsNdCMCn5oCFGm0aI=";
+    hash = "sha256-XHXar1xLKqeYJ5rGBENmydLu58qkH7GXOvrUujn6TMo=";
   };
 
-  vendorHash = "sha256-4zQy7PFC41iBVKvDRaW2zUnUzCSQmjAmyKsdnLDUHJ8=";
+  vendorHash = "sha256-wLHnY/vX4ARd3Tx03f/GNCnILrmMNOEUK8o4GItfTJM=";
 
   nativeBuildInputs = [ installShellFiles ];
 
