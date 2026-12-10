From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openfga: 1.23.0 -> 1.23.1
Date: Thu, 10 Dec 2026 10:05:17 +0000
Message-ID: <600262.patch.864efb6c0e80@nixpkgs.nixlore.dev>
In-Reply-To: <600262@nixpkgs.nixlore.dev>
References: <600262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600262/commits/864efb6c0e805168c06a1f678ae2ed43895c5345
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openfga/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openfga/package.nix b/pkgs/by-name/op/openfga/package.nix
index b8068ac7cce9..00214818ca5b 100644
--- a/pkgs/by-name/op/openfga/package.nix
+++ b/pkgs/by-name/op/openfga/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "openfga";
-  version = "1.23.0";
+  version = "1.23.1";
 
   src = fetchFromGitHub {
     owner = "openfga";
     repo = "openfga";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-LCFPfmdg2YWHn9xtyjoTi8+o0Y/5rZ2FqTahNcB1wr0=";
+    hash = "sha256-9BblsGi/Sq+HSaTtHW+yF0xzIK+bkU8Kak0R88oCJhE=";
   };
 
-  vendorHash = "sha256-O7hh2FGNg0uf0HlDOEqh4joidAYBcOiwhoCuOkIWrn8=";
+  vendorHash = "sha256-0YRfp1rl1/gx09/dWPMWcMWl53tfRBxOA9pTN7uj3FE=";
 
   nativeBuildInputs = [ installShellFiles ];
 
