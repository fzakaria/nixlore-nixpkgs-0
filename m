From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ristretto: 0.13.4 -> 0.14.0
Date: Tue, 10 Mar 2026 06:02:31 +0000
Message-ID: <498463.patch.fa1bcf80a671@nixpkgs.nixlore.dev>
In-Reply-To: <498463@nixpkgs.nixlore.dev>
References: <498463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498463/commits/fa1bcf80a671c14c7527b0c135f95e04c6e3a6e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
