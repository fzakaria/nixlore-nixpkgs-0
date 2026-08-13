From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free5gc-ausf: 1.4.3 -> 1.4.5
Date: Thu, 13 Aug 2026 21:30:09 +0000
Message-ID: <552431.patch.a61cc0aacef5@nixpkgs.nixlore.dev>
In-Reply-To: <552431@nixpkgs.nixlore.dev>
References: <552431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552431/commits/a61cc0aacef54a823eaf868b1217d3b0f26b2efa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free5gc-ausf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/free5gc-ausf/package.nix b/pkgs/by-name/fr/free5gc-ausf/package.nix
index a852c9e22b9a..c2fe5059c95a 100644
--- a/pkgs/by-name/fr/free5gc-ausf/package.nix
+++ b/pkgs/by-name/fr/free5gc-ausf/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "free5gc-ausf";
-  version = "1.4.3";
+  version = "1.4.5";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "free5gc";
     repo = "ausf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S96QhcerwA2c/fW7J0C4HlcQVeSHrob4VCKOSd4iUpo=";
+    hash = "sha256-2z8T4ir6MIdugkE/o0RBSPv03EG5Ak2XiGPanvFGZ0Y=";
   };
 
-  vendorHash = "sha256-8oATdtM8pA8KKgPHFCqsEM0Lo93ZBkoTqLRPfHywCOY=";
+  vendorHash = "sha256-WTD8xPEGCGUIGRy5tUrfVlhBpEhE/4C5gC5ILJ++ePE=";
 
   ldflags = [
     "-X github.com/free5gc/util/version.VERSION=v${finalAttrs.version}"
