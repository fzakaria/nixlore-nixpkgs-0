From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free5gc-ausf: 1.4.5 -> 1.4.6
Date: Sat, 03 Oct 2026 09:58:26 +0000
Message-ID: <569731.patch.e69b92b850e5@nixpkgs.nixlore.dev>
In-Reply-To: <569731@nixpkgs.nixlore.dev>
References: <569731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569731/commits/e69b92b850e502a3b9015ff87cd47473834e62ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free5gc-ausf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/free5gc-ausf/package.nix b/pkgs/by-name/fr/free5gc-ausf/package.nix
index c2fe5059c95a..72153884c951 100644
--- a/pkgs/by-name/fr/free5gc-ausf/package.nix
+++ b/pkgs/by-name/fr/free5gc-ausf/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "free5gc-ausf";
-  version = "1.4.5";
+  version = "1.4.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "free5gc";
     repo = "ausf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2z8T4ir6MIdugkE/o0RBSPv03EG5Ak2XiGPanvFGZ0Y=";
+    hash = "sha256-TVAoLnEYVsVj0/x/eU/tUzz0lAv//TQpAShlo8pvEXI=";
   };
 
-  vendorHash = "sha256-WTD8xPEGCGUIGRy5tUrfVlhBpEhE/4C5gC5ILJ++ePE=";
+  vendorHash = "sha256-4Apt0g0fEi4rrWiVUeTYR9UpKH+k2DeBfx5UimcQVP8=";
 
   ldflags = [
     "-X github.com/free5gc/util/version.VERSION=v${finalAttrs.version}"
