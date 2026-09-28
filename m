From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] z13ctl: 1.1.6 -> 1.3.2
Date: Mon, 28 Sep 2026 14:04:09 +0000
Message-ID: <567885.patch.a3d46ceccdc6@nixpkgs.nixlore.dev>
In-Reply-To: <567885@nixpkgs.nixlore.dev>
References: <567885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567885/commits/a3d46ceccdc6f4404ce576487cbfe5d24826f5c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/z1/z13ctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/z1/z13ctl/package.nix b/pkgs/by-name/z1/z13ctl/package.nix
index 16a6dc1cb9eb..b95f3529bd39 100644
--- a/pkgs/by-name/z1/z13ctl/package.nix
+++ b/pkgs/by-name/z1/z13ctl/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "z13ctl";
-  version = "1.1.6";
+  version = "1.3.2";
 
   src = fetchFromGitHub {
     owner = "dahui";
     repo = "z13ctl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-21mdAzbw8JISDLG7iSEI4VCephDTtbioN0/RRxvCLR8=";
+    hash = "sha256-oHGZS45ciompNiSWqP1yS4WnKV47QrO7lBQS4cLwgDs=";
   };
 
-  vendorHash = "sha256-ftkcianIR36PNAoMOVuk4lUr7goWUcHhjyNseUraJU0=";
+  vendorHash = "sha256-KtH7NnJczELuDXCQK7VnI1Cg7if9USxyuADEuYhETwk=";
 
   subPackages = [ "." ];
 
