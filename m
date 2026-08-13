From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free5gc-udm: 1.4.3 -> 1.4.5
Date: Thu, 13 Aug 2026 21:42:40 +0000
Message-ID: <552439.patch.5c8cb8342eb5@nixpkgs.nixlore.dev>
In-Reply-To: <552439@nixpkgs.nixlore.dev>
References: <552439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552439/commits/5c8cb8342eb566725d534a1745d193aff8b377f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free5gc-udm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/free5gc-udm/package.nix b/pkgs/by-name/fr/free5gc-udm/package.nix
index aba5838a5fbe..56e3901cb7ab 100644
--- a/pkgs/by-name/fr/free5gc-udm/package.nix
+++ b/pkgs/by-name/fr/free5gc-udm/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "free5gc-udm";
-  version = "1.4.3";
+  version = "1.4.5";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "free5gc";
     repo = "udm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sxksDLI3xV/vz48F9s3TUga6hORaqRTwIiCzeNS0Ijs=";
+    hash = "sha256-FwuKpZ8nrPnZMWqUJE/FRdx0yGA+MWC4VqhSZWFc0Fo=";
   };
 
-  vendorHash = "sha256-dl9rNeh4NurAcTFsca2189ReFdg8e5sMjvVGfe8EMWc=";
+  vendorHash = "sha256-BY//bZHISOsfN+ji5PK/bZ7zQkEXVUEdav11L/V0NW0=";
 
   ldflags = [
     "-X github.com/free5gc/util/version.VERSION=v${finalAttrs.version}"
