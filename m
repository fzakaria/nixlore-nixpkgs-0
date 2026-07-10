From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geoipupdate: 7.1.1 -> 8.0.0
Date: Fri, 10 Jul 2026 21:05:08 +0000
Message-ID: <540506.patch.ef6e6abd839e@nixpkgs.nixlore.dev>
In-Reply-To: <540506@nixpkgs.nixlore.dev>
References: <540506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540506/commits/ef6e6abd839ee7bfa6c53bfc1170daa625bc3b3b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geoipupdate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ge/geoipupdate/package.nix b/pkgs/by-name/ge/geoipupdate/package.nix
index 210c27fd5198..41916b8dd111 100644
--- a/pkgs/by-name/ge/geoipupdate/package.nix
+++ b/pkgs/by-name/ge/geoipupdate/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "geoipupdate";
-  version = "7.1.1";
+  version = "8.0.0";
 
   src = fetchFromGitHub {
     owner = "maxmind";
     repo = "geoipupdate";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-ATvQLN5i2Wc+kGBPsF0z3LrfjHkeGhjp6cwtgPFLRGk=";
+    sha256 = "sha256-JGJOHFxRjK9N1jWgOwot84biWyNQEvbVXOFqrxRtRlY=";
   };
 
-  vendorHash = "sha256-0/F9jUaqWG6yn8ciXhzzTctQzw1EffsVIJiDLpWyHTQ=";
+  vendorHash = "sha256-CRJmTycjg195aYhGp85d1gCbbStaPBsfwKcXljpt4Ko=";
 
   ldflags = [ "-X main.version=${finalAttrs.version}" ];
 
