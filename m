From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goldilocks: 4.16.3 -> 4.16.5
Date: Sun, 29 Nov 2026 07:32:32 +0000
Message-ID: <594926.patch.f793a8fa0c82@nixpkgs.nixlore.dev>
In-Reply-To: <594926@nixpkgs.nixlore.dev>
References: <594926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594926/commits/f793a8fa0c821fe8d5e47102779b0953e903dadc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goldilocks/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goldilocks/package.nix b/pkgs/by-name/go/goldilocks/package.nix
index e2fc75814cf6..84c895458fe8 100644
--- a/pkgs/by-name/go/goldilocks/package.nix
+++ b/pkgs/by-name/go/goldilocks/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "goldilocks";
-  version = "4.16.3";
+  version = "4.16.5";
 
   src = fetchFromGitHub {
     owner = "FairwindsOps";
     repo = "goldilocks";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WeYpAbDPf1eal3m3n0AnpeN2mTqcjzWuMWXf9uZie8A=";
+    hash = "sha256-wroNpYdswAAH33qL4mHUyYGV82LvQ4O3TC15z764ocE=";
   };
 
-  vendorHash = "sha256-SIqPB2W1vScH2r6OYD6qVecTdzhtyIaFM2gsHrocIOY=";
+  vendorHash = "sha256-IC7iqWR8bJyHKTlffUCM/WCioudQdvMuiAB0Htg1qGU=";
 
   __structuredAttrs = true;
 
