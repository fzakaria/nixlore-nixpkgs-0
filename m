From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jwx: 4.6.0 -> 4.7.0
Date: Fri, 27 Nov 2026 07:53:48 +0000
Message-ID: <594005.patch.92fae564ed3f@nixpkgs.nixlore.dev>
In-Reply-To: <594005@nixpkgs.nixlore.dev>
References: <594005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594005/commits/92fae564ed3f9ae62a959081c719aa93e1be4477
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jw/jwx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jw/jwx/package.nix b/pkgs/by-name/jw/jwx/package.nix
index 529bb47c88b9..362d8a995afd 100644
--- a/pkgs/by-name/jw/jwx/package.nix
+++ b/pkgs/by-name/jw/jwx/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "jwx";
-  version = "4.6.0";
+  version = "4.7.0";
 
   src = fetchFromGitHub {
     owner = "lestrrat-go";
     repo = "jwx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/BIpIv5lwOzgaIgQDEod65Jsd0B9ZO4RxGI9PnFKqSs=";
+    hash = "sha256-7+gck61JVMA1ac4SlkNsZEoxwE7L4sA3RIO1iz2qQJ4=";
   };
 
-  vendorHash = "sha256-p3D0Wt39d9WeOyynSyJC9m20ovSTCRIvjppkIGTzAUE=";
+  vendorHash = "sha256-8GmChvWJdsRS6TdYD1vfFr5wrHTfTR4zCHkFRg2lmzI=";
 
   sourceRoot = "${finalAttrs.src.name}/cmd/jwx";
 
