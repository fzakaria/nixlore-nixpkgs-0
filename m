From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chart-testing: 3.14.0 -> 3.15.0
Date: Tue, 10 Nov 2026 19:29:05 +0000
Message-ID: <586337.patch.6ac634f2cd19@nixpkgs.nixlore.dev>
In-Reply-To: <586337@nixpkgs.nixlore.dev>
References: <586337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586337/commits/6ac634f2cd19d12be7ea186a292bda62474003cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chart-testing/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chart-testing/package.nix b/pkgs/by-name/ch/chart-testing/package.nix
index 879c0874451b..7cc23e118852 100644
--- a/pkgs/by-name/ch/chart-testing/package.nix
+++ b/pkgs/by-name/ch/chart-testing/package.nix
@@ -14,16 +14,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "chart-testing";
-  version = "3.14.0";
+  version = "3.15.0";
 
   src = fetchFromGitHub {
     owner = "helm";
     repo = "chart-testing";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wdUUo19bFf3ov+Rd+JV6CtbH9TWGC73lWRrNLOfNGR8=";
+    hash = "sha256-vVF//TfhAep+lUvh1pQRlIBP9/7KTERiHVQyE/hr23M=";
   };
 
-  vendorHash = "sha256-29rGyStJsnhJiO01DIFf/ROaYsXGg3YRJatdzC6A7JU=";
+  vendorHash = "sha256-uy5a3kBiMro8SgFgmamXYyjiySgnebwx/R+3UOqEcr8=";
 
   postPatch = ''
     substituteInPlace pkg/config/config.go \
