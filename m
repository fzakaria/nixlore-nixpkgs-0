From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free5gc-udm: 1.4.5 -> 1.4.6
Date: Sat, 03 Oct 2026 10:11:45 +0000
Message-ID: <569736.patch.2105c1dc4f0c@nixpkgs.nixlore.dev>
In-Reply-To: <569736@nixpkgs.nixlore.dev>
References: <569736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569736/commits/2105c1dc4f0c59e3bcce57c4d32e918dd63fa068
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free5gc-udm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/free5gc-udm/package.nix b/pkgs/by-name/fr/free5gc-udm/package.nix
index 56e3901cb7ab..25108d6b70c3 100644
--- a/pkgs/by-name/fr/free5gc-udm/package.nix
+++ b/pkgs/by-name/fr/free5gc-udm/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "free5gc-udm";
-  version = "1.4.5";
+  version = "1.4.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "free5gc";
     repo = "udm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FwuKpZ8nrPnZMWqUJE/FRdx0yGA+MWC4VqhSZWFc0Fo=";
+    hash = "sha256-MTPSBNka9kB+lghDs0HTmjNveVIcHr2FR63XQntA6SY=";
   };
 
-  vendorHash = "sha256-BY//bZHISOsfN+ji5PK/bZ7zQkEXVUEdav11L/V0NW0=";
+  vendorHash = "sha256-RYTiRhKWZ7popBqRE3dvjBxLvRVY9Zwwt1zkrY7KAOw=";
 
   ldflags = [
     "-X github.com/free5gc/util/version.VERSION=v${finalAttrs.version}"
