From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bobgen: 0.50.0 -> 0.51.0
Date: Fri, 27 Nov 2026 09:47:55 +0000
Message-ID: <594045.patch.301e99647b6a@nixpkgs.nixlore.dev>
In-Reply-To: <594045@nixpkgs.nixlore.dev>
References: <594045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594045/commits/301e99647b6ab05a38c3efc0e811315f93a38e1b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bobgen/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bobgen/package.nix b/pkgs/by-name/bo/bobgen/package.nix
index 2c004741749b..f1b626381183 100644
--- a/pkgs/by-name/bo/bobgen/package.nix
+++ b/pkgs/by-name/bo/bobgen/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "bobgen";
-  version = "0.50.0";
+  version = "0.51.0";
 
   src = fetchFromGitHub {
     owner = "stephenafamo";
     repo = "bob";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WZFPVAyjnS4MllweqtIHXcTuf3jSFY87A8EL1+7cKIE=";
+    hash = "sha256-0geFucE4YCqGObqNMZ1aLAas+JVuZtF0bhbDczqCkpQ=";
   };
 
-  vendorHash = "sha256-fQmhAuxl23jRGJ4ysKh9QiiA8dtZlM37dE9aBXrYwao=";
+  vendorHash = "sha256-RLMF61rEggBO+79hxdbo7YoAZWZ4orCx5124rAPY/kc=";
 
   subPackages = [
     "gen/bobgen-sql"
