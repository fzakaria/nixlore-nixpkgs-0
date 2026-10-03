From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free5gc-nef: 1.2.5 -> 1.2.6
Date: Sat, 03 Oct 2026 10:06:55 +0000
Message-ID: <569734.patch.66d52ad1851f@nixpkgs.nixlore.dev>
In-Reply-To: <569734@nixpkgs.nixlore.dev>
References: <569734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569734/commits/66d52ad1851f89b1b49e45af25d8037359c48e9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free5gc-nef/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/free5gc-nef/package.nix b/pkgs/by-name/fr/free5gc-nef/package.nix
index 65327be3c342..67fae4443271 100644
--- a/pkgs/by-name/fr/free5gc-nef/package.nix
+++ b/pkgs/by-name/fr/free5gc-nef/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "free5gc-nef";
-  version = "1.2.5";
+  version = "1.2.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "free5gc";
     repo = "nef";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5cUle41UhaNNFcFg5IwOXVDbIJoHQ2Fql6flS3NZjLk=";
+    hash = "sha256-O/1SvdjjxOnPBjJzUpCqmgwJqchExH6eXz+sgKtfaxQ=";
   };
 
-  vendorHash = "sha256-qzy6ul1qnp830JdIxucFFvJjngRbZIpwcN56stiz1NA=";
+  vendorHash = "sha256-10JCH28z5sZbK19YkFZ4Xtjjhj/+91Mt9HZN70rNXzw=";
 
   ldflags = [
     "-X github.com/free5gc/util/version.VERSION=v${finalAttrs.version}"
