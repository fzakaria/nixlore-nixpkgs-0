From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubescape: 4.0.19 -> 4.0.20
Date: Mon, 09 Nov 2026 15:52:37 +0000
Message-ID: <585540.patch.e1de26a6020a@nixpkgs.nixlore.dev>
In-Reply-To: <585540@nixpkgs.nixlore.dev>
References: <585540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585540/commits/e1de26a6020a89af2a1d5d8ca4b9d4ff5080afc9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubescape/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/kubescape/package.nix b/pkgs/by-name/ku/kubescape/package.nix
index f71102e2b3bb..2f64a0322b14 100644
--- a/pkgs/by-name/ku/kubescape/package.nix
+++ b/pkgs/by-name/ku/kubescape/package.nix
@@ -10,13 +10,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "kubescape";
-  version = "4.0.19";
+  version = "4.0.20";
 
   src = fetchFromGitHub {
     owner = "kubescape";
     repo = "kubescape";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/g+Wof8KHc9l9enBpZCfrX6cgQzaFXIenbcZLTEeW28=";
+    hash = "sha256-M0Ye2qICyduA3y0bfUyL70+1A3qYdkCdWCwQK4RQgTU=";
     fetchSubmodules = true;
   };
 
