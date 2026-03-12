From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotmplfmt: 1.0.22 -> 1.0.25
Date: Thu, 12 Mar 2026 10:17:14 +0000
Message-ID: <499204.patch.ea223c00b636@nixpkgs.nixlore.dev>
In-Reply-To: <499204@nixpkgs.nixlore.dev>
References: <499204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499204/commits/ea223c00b6368cdb29c700cbe080f4650ba452cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotmplfmt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gotmplfmt/package.nix b/pkgs/by-name/go/gotmplfmt/package.nix
index 60d7b95c7286..aa1fb33e4cc5 100644
--- a/pkgs/by-name/go/gotmplfmt/package.nix
+++ b/pkgs/by-name/go/gotmplfmt/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "gotmplfmt";
-  version = "1.0.22";
+  version = "1.0.25";
 
   src = fetchFromGitHub {
     owner = "miekg";
     repo = "gotmplfmt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-87TcSEV4tJXf7a9Sml5H7mdVGYd4z7yJRxdkZFYm5DQ=";
+    hash = "sha256-mJkQP2nAVGqvxthrkLU4MmydPE/h+hcHM9c5/SRLj+4=";
   };
 
   vendorHash = "sha256-uPqabZgQGQulf+F3BvMLhv4O0h5jOq12F7K60u5xjtA=";
