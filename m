From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libresidfp: 1.2.3 -> 1.3.0
Date: Wed, 25 Nov 2026 14:56:21 +0000
Message-ID: <593117.patch.b19c37079b01@nixpkgs.nixlore.dev>
In-Reply-To: <593117@nixpkgs.nixlore.dev>
References: <593117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593117/commits/b19c37079b017edb209c4ce8d9a4ae20a0698304
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libresidfp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libresidfp/package.nix b/pkgs/by-name/li/libresidfp/package.nix
index 5ec3c05445a3..f217d3cab464 100644
--- a/pkgs/by-name/li/libresidfp/package.nix
+++ b/pkgs/by-name/li/libresidfp/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libresidfp";
-  version = "1.2.3";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "libsidplayfp";
     repo = "libresidfp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F3EjOqEcv1JfoEPyA72NRK4FoAbb5Zbhg2FVZ3VRbkM=";
+    hash = "sha256-MvPunmRmrjiEWE2434OzMPP7zkPHtoRWDzH6KknWtBA=";
   };
 
   strictDeps = true;
