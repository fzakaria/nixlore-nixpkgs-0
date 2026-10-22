From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] favirecon: 1.0.4 -> 1.1.0
Date: Thu, 22 Oct 2026 12:48:44 +0000
Message-ID: <577358.patch.0355ff2263da@nixpkgs.nixlore.dev>
In-Reply-To: <577358@nixpkgs.nixlore.dev>
References: <577358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577358/commits/0355ff2263dac171699f1d41b971717bb8fb706b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/favirecon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/favirecon/package.nix b/pkgs/by-name/fa/favirecon/package.nix
index f1acdd37bb80..70bad2e4a213 100644
--- a/pkgs/by-name/fa/favirecon/package.nix
+++ b/pkgs/by-name/fa/favirecon/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "favirecon";
-  version = "1.0.4";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "edoardottt";
     repo = "favirecon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LgwwkHKKsGMOTi6VX/Fc4+vAYUc044i1CrxQO3Ci7nQ=";
+    hash = "sha256-/CnhvcFNLNj8dFqypgXmOkteKepNmIH1icOXnldA/T8=";
   };
 
-  vendorHash = "sha256-KRNzKPYCcOOvi7kP6fRMh7LBkMwSssmvUoRlH+jZPu8=";
+  vendorHash = "sha256-v/SBkfyO+NI+LXBK2OOTchmydIw69ycNF6amPOVt4rA=";
 
   ldflags = [ "-s" ];
 
