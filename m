From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hcledit: 0.2.18 -> 0.2.19
Date: Mon, 26 Oct 2026 08:32:54 +0000
Message-ID: <579132.patch.3484266352b5@nixpkgs.nixlore.dev>
In-Reply-To: <579132@nixpkgs.nixlore.dev>
References: <579132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579132/commits/3484266352b556bcf56d1dba2a604ea91b843954
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hc/hcledit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hc/hcledit/package.nix b/pkgs/by-name/hc/hcledit/package.nix
index 99d8f7944fdf..8d786080434f 100644
--- a/pkgs/by-name/hc/hcledit/package.nix
+++ b/pkgs/by-name/hc/hcledit/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "hcledit";
-  version = "0.2.18";
+  version = "0.2.19";
 
   src = fetchFromGitHub {
     owner = "minamijoyo";
     repo = "hcledit";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-WELq0vHXMR3gRyO6ALyl+FP11sp919Emm0q2RyGYa7Y=";
+    hash = "sha256-hX3ioyzZFdas4aPE6/fdxevA3leAn9foYiuoIzkfYA0=";
   };
 
-  vendorHash = "sha256-ThhZKZRODvjB4ityDFTf77XQVwcICkbKhDH2BEf3nz0=";
+  vendorHash = "sha256-3LNpAj0R0wI3Mhs7wryt2S5AWEt+UQ28tDrAQl20PK8=";
 
   meta = {
     description = "Command line editor for HCL";
