From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkmate: 1.5.1 -> 1.5.3
Date: Fri, 11 Sep 2026 21:16:25 +0000
Message-ID: <562396.patch.22b88cc6ca33@nixpkgs.nixlore.dev>
In-Reply-To: <562396@nixpkgs.nixlore.dev>
References: <562396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562396/commits/22b88cc6ca33e6821cfa6ce2f9135325f02365aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/checkmate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/checkmate/package.nix b/pkgs/by-name/ch/checkmate/package.nix
index 75923c5a32b3..3e0724be0573 100644
--- a/pkgs/by-name/ch/checkmate/package.nix
+++ b/pkgs/by-name/ch/checkmate/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "checkmate";
-  version = "1.5.1";
+  version = "1.5.3";
 
   src = fetchFromGitHub {
     owner = "adedayo";
     repo = "checkmate";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-163Cuma3110EztauICtiNZvWxIRFjTvYZF2mD6C0vjE=";
+    hash = "sha256-R4gzykT44AbcuU4lFbZuEjL9vUZpDtXZy4HNs48nlms=";
   };
 
-  vendorHash = "sha256-BhdRAlMKjhb2haRb38JYBMTIMa4iFJEfzxWLQuMC1bI=";
+  vendorHash = "sha256-D2ifIakC/j6M5mqV/ZlgNSUBlfMnc21GjHWovbOkDfs=";
 
   subPackages = [ "." ];
 
