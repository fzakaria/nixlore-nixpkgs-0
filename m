From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshm: 1.11.0 -> 1.12.0
Date: Sun, 08 Nov 2026 22:48:48 +0000
Message-ID: <585163.patch.899e77ad0958@nixpkgs.nixlore.dev>
In-Reply-To: <585163@nixpkgs.nixlore.dev>
References: <585163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585163/commits/899e77ad0958d3f2e02d22c5829eaa8c6ca8bdbb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sshm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ss/sshm/package.nix b/pkgs/by-name/ss/sshm/package.nix
index d62414c86a2c..841d7e15913c 100644
--- a/pkgs/by-name/ss/sshm/package.nix
+++ b/pkgs/by-name/ss/sshm/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "sshm";
-  version = "1.11.0";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "Gu1llaum-3";
     repo = "sshm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eqObVdyfGAD+kiIvRZZOHPVtFzYnGztVn2odsE+voLI=";
+    hash = "sha256-Vi41BWLLGZu3zd1mfT2eCzaQGLttO6fBb8kQUA8DORA=";
   };
 
   vendorHash = "sha256-aU/+bxcETs/Jq5FVAdiioyuc1AufvWeiqFQ7uo1cK1k=";
