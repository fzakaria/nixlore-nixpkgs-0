From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopass-jsonapi: 1.17.0 -> 1.17.2
Date: Fri, 11 Sep 2026 22:08:18 +0000
Message-ID: <562406.patch.8f0122a95a1d@nixpkgs.nixlore.dev>
In-Reply-To: <562406@nixpkgs.nixlore.dev>
References: <562406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562406/commits/8f0122a95a1d58cc7abcb475bf9998ee276c4463
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopass-jsonapi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopass-jsonapi/package.nix b/pkgs/by-name/go/gopass-jsonapi/package.nix
index b56a1ed69f7e..0a34b1ad8d67 100644
--- a/pkgs/by-name/go/gopass-jsonapi/package.nix
+++ b/pkgs/by-name/go/gopass-jsonapi/package.nix
@@ -25,16 +25,16 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "gopass-jsonapi";
-  version = "1.17.0";
+  version = "1.17.2";
 
   src = fetchFromGitHub {
     owner = "gopasspw";
     repo = "gopass-jsonapi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fYkBSwAeAlvqKyMugmITyXxbuvhdCO0Cmvnu8jFgCi4=";
+    hash = "sha256-rSRFw8Rco82Rg01MSq2Ds+RxbnaBbmQiBdBCFtHrA6k=";
   };
 
-  vendorHash = "sha256-Pa3s5Fv3IU6IeOq1TMl/zPynS+dPtUr+xTbastOQ05U=";
+  vendorHash = "sha256-yuZ6N26b/SaBxIX0apXndUK8XvtSt2SqVqfTqGZp+eY=";
 
   subPackages = [ "." ];
 
