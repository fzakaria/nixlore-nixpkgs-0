From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ristretto: 0.13.4 -> 0.14.0
Date: Mon, 09 Mar 2026 13:21:01 +0000
Message-ID: <498224.patch.80aabbce0fd6@nixpkgs.nixlore.dev>
In-Reply-To: <498224@nixpkgs.nixlore.dev>
References: <498224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498224/commits/80aabbce0fd6ae648149919faef4c04e22cde692
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/ristretto/-/compare/ristretto-0.13.4...ristretto-0.14.0
---
 pkgs/by-name/ri/ristretto/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/ristretto/package.nix b/pkgs/by-name/ri/ristretto/package.nix
index a31ad58933bd..91f4e55af016 100644
--- a/pkgs/by-name/ri/ristretto/package.nix
+++ b/pkgs/by-name/ri/ristretto/package.nix
@@ -24,14 +24,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ristretto";
-  version = "0.13.4";
+  version = "0.14.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "apps";
     repo = "ristretto";
     tag = "ristretto-${finalAttrs.version}";
-    hash = "sha256-X0liZddeEOxlo0tyn3Irvo0+MTnMFuvKY2m4h+/EI2E=";
+    hash = "sha256-3Jlm0fqFKOQF9DG1hqc7P2MrILDe/gKkxkT9WPRflBo=";
   };
 
   strictDeps = true;
