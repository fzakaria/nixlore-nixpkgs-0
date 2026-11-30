From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mc-monitor: 1.18.3 -> 1.21.1
Date: Mon, 30 Nov 2026 18:25:24 +0000
Message-ID: <595698.patch.408d8a23f1d9@nixpkgs.nixlore.dev>
In-Reply-To: <595698@nixpkgs.nixlore.dev>
References: <595698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595698/commits/408d8a23f1d9f6a51ec9c9d545930e9c2e38a311
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mc-monitor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mc/mc-monitor/package.nix b/pkgs/by-name/mc/mc-monitor/package.nix
index 442160809533..a525af0318bb 100644
--- a/pkgs/by-name/mc/mc-monitor/package.nix
+++ b/pkgs/by-name/mc/mc-monitor/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "mc-monitor";
-  version = "1.18.3";
+  version = "1.21.1";
 
   src = fetchFromGitHub {
     owner = "itzg";
     repo = "mc-monitor";
     tag = finalAttrs.version;
-    hash = "sha256-0BOoCgIP/T0uFZza3VBjS5FxlGQQVx1JIZiRN1Aemp4=";
+    hash = "sha256-t/kvq881EP6iID91ytfsc1clDn1+zWt82Qnfc5AXny0=";
   };
 
   __structuredAttrs = true;
