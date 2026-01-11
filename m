From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cariddi: 1.4.4 -> 1.4.5
Date: Sun, 11 Jan 2026 17:12:06 +0000
Message-ID: <479095.patch.d306264a186c@nixpkgs.nixlore.dev>
In-Reply-To: <479095@nixpkgs.nixlore.dev>
References: <479095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479095/commits/d306264a186c5bd11fea25e6e01739f137312b52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cariddi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cariddi/package.nix b/pkgs/by-name/ca/cariddi/package.nix
index 39cbdab5c9b5..4612831933bc 100644
--- a/pkgs/by-name/ca/cariddi/package.nix
+++ b/pkgs/by-name/ca/cariddi/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "cariddi";
-  version = "1.4.4";
+  version = "1.4.5";
 
   src = fetchFromGitHub {
     owner = "edoardottt";
     repo = "cariddi";
     tag = "v${version}";
-    hash = "sha256-1u8UB4nK3Jqb3Ah+A6yCPqGkVOPJOG/oliJLUCNuVgI=";
+    hash = "sha256-ULeG+TmpRbHT+GsEuEsSSCzlOwRzDzUZmPZNN7KZdrA=";
   };
 
-  vendorHash = "sha256-nCxAlrIprCbdCHo/5IWriK19bo9sm5NQkJ+EwYCw+Bs=";
+  vendorHash = "sha256-DgyDRMDYBC4GVuffJCrNpoDsqtpZ/LH++q5zXdkC1YE=";
 
   ldflags = [
     "-w"
