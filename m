From: "Matt Christiansen" <matt@nikore.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zx: pin nodejs to nodejs_22
Date: Tue, 06 Jan 2026 00:26:26 +0000
Message-ID: <477321.patch.19e0eaa43c91@nixpkgs.nixlore.dev>
In-Reply-To: <477321@nixpkgs.nixlore.dev>
References: <477321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477321/commits/19e0eaa43c917bc2cbc3557396c1a73b3328a04e
X-GitHub-Login: nikore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zx/zx/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/zx/zx/package.nix b/pkgs/by-name/zx/zx/package.nix
index ada370da25cd..32a8094310d6 100644
--- a/pkgs/by-name/zx/zx/package.nix
+++ b/pkgs/by-name/zx/zx/package.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   fetchFromGitHub,
   esbuild,
+  nodejs_22,
   versionCheckHook,
   nix-update-script,
 }:
@@ -45,6 +46,8 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = "sha256-yr4oPr4tTFfl+uUc2RJnVkmzSVHrw2adzWuZ+R2bQaU=";
 
+  nodejs = nodejs_22;
+
   makeCacheWritable = true;
 
   npmFlags = [ "--legacy-peer-deps" ];
