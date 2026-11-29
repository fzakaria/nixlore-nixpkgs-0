From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-ktop: 0.7.2 -> 0.7.9
Date: Sun, 29 Nov 2026 15:11:00 +0000
Message-ID: <595073.patch.def4b7e86883@nixpkgs.nixlore.dev>
In-Reply-To: <595073@nixpkgs.nixlore.dev>
References: <595073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595073/commits/def4b7e868836e05e4ceec2b3c8927fb64d377b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-ktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubectl-ktop/package.nix b/pkgs/by-name/ku/kubectl-ktop/package.nix
index e7bdbf85bc9a..7a787c2f93ad 100644
--- a/pkgs/by-name/ku/kubectl-ktop/package.nix
+++ b/pkgs/by-name/ku/kubectl-ktop/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubectl-ktop";
-  version = "0.7.2";
+  version = "0.7.9";
 
   src = fetchFromGitHub {
     owner = "vladimirvivien";
     repo = "ktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8y+E5FjBJES+h8uAA63lk3bHh+wGyAoeoZPlmDoo088=";
+    hash = "sha256-owySWr0vXYBGFJlUpQdODfVLo6jcdSQiO73bU926Qmg=";
   };
 
-  vendorHash = "sha256-xJm8XCShiPPPPguU89bmpjmYGuRlegcvtV178Vi77i0=";
+  vendorHash = "sha256-wacVcZi6kJ1LGi4vv+ScZKKNt7qxi4uqNLcQjjyKzIs=";
 
   excludedPackages = [ ".ci" ];
 
