From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] super: 0.3.0 -> 0.5.0
Date: Thu, 12 Nov 2026 07:36:30 +0000
Message-ID: <587057.patch.6024aa24eaf2@nixpkgs.nixlore.dev>
In-Reply-To: <587057@nixpkgs.nixlore.dev>
References: <587057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587057/commits/6024aa24eaf2266ed9bdda9224523e67e8afbd81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/super/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/super/package.nix b/pkgs/by-name/su/super/package.nix
index 0c277f7d2641..f6b951e85c7e 100644
--- a/pkgs/by-name/su/super/package.nix
+++ b/pkgs/by-name/su/super/package.nix
@@ -7,16 +7,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "super";
-  version = "0.3.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "superdb";
     repo = "super";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T/L5w15gZVTbs0jHTkHPnHwTJ2s+ILfouHyQMEXkq1M=";
+    hash = "sha256-ake3/698P2aUKC0Zp+glWJzc2ddnx+MpmlnzTqDoiVc=";
   };
 
-  vendorHash = "sha256-EkQatync50uz4dSVrX0lIAh4FaEMRR6UTsYZATi+kNw=";
+  vendorHash = "sha256-THsPGjeFp4A0DKODAS/GHQISeqTuYWMk5TJR8tyaU50=";
 
   ldflags = [
     "-s"
