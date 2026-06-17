From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] rgx: 0.12.6 -> 0.14.1
Date: Wed, 17 Jun 2026 02:20:07 +0000
Message-ID: <532521.patch.bf0f7d2880ca@nixpkgs.nixlore.dev>
In-Reply-To: <532521@nixpkgs.nixlore.dev>
References: <532521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532521/commits/bf0f7d2880caa027711cb0caa6fc2fb2cf17c241
X-GitHub-Login: lebensterben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b221369b3833944c1fbf241e77c58f645372d345)
---
 pkgs/by-name/rg/rgx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rg/rgx/package.nix b/pkgs/by-name/rg/rgx/package.nix
index 361f9b517a2a..76f73023b76a 100644
--- a/pkgs/by-name/rg/rgx/package.nix
+++ b/pkgs/by-name/rg/rgx/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rgx";
-  version = "0.12.6";
+  version = "0.14.1";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "brevity1swos";
     repo = "rgx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YdbuyVhqu1LUaHecF1iFS62/qcW9IgXPlsEoWpNdrEQ=";
+    hash = "sha256-4ubPvcxRjwIbPsnxEu6QXPflPUJRnij8WIKeFT+Jxkg=";
   };
 
-  cargoHash = "sha256-ILq0oB+Xq4agQMWqGLV0LC4NlMkUMVFppLJ+FJpsTRM=";
+  cargoHash = "sha256-u0qCt/XwCayAOKDwD+nQiy41F/x6HORZmqzgpTsBdzM=";
 
   buildInputs = [ pcre2 ];
 
