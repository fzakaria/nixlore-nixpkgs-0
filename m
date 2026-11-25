From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] z13ctl: 1.3.2 -> 1.4.4
Date: Wed, 25 Nov 2026 19:09:58 +0000
Message-ID: <593235.patch.ffce80687a80@nixpkgs.nixlore.dev>
In-Reply-To: <593235@nixpkgs.nixlore.dev>
References: <593235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593235/commits/ffce80687a802d56185d6884e2bee7f7fcd5be28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/z1/z13ctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/z1/z13ctl/package.nix b/pkgs/by-name/z1/z13ctl/package.nix
index b95f3529bd39..f2cc08be2189 100644
--- a/pkgs/by-name/z1/z13ctl/package.nix
+++ b/pkgs/by-name/z1/z13ctl/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "z13ctl";
-  version = "1.3.2";
+  version = "1.4.4";
 
   src = fetchFromGitHub {
     owner = "dahui";
     repo = "z13ctl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oHGZS45ciompNiSWqP1yS4WnKV47QrO7lBQS4cLwgDs=";
+    hash = "sha256-M4Aw0SOV53b7rYqxJy2aj+nXeDVFzsGkhX2V5F/7T2o=";
   };
 
-  vendorHash = "sha256-KtH7NnJczELuDXCQK7VnI1Cg7if9USxyuADEuYhETwk=";
+  vendorHash = "sha256-MmTbodDm6g8HFWOF4ziOUJkk7T0WIy3ZldYQFMX+ID0=";
 
   subPackages = [ "." ];
 
