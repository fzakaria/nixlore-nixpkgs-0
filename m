From: "airone01" <airone01@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] docker-compose: 5.6.1 -> 5.7.0
Date: Mon, 07 Dec 2026 13:05:48 +0000
Message-ID: <598759.patch.2c5ff1325d04@nixpkgs.nixlore.dev>
In-Reply-To: <598759@nixpkgs.nixlore.dev>
References: <598759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598759/commits/2c5ff1325d04f98f8f3074ab34b4813c46e543ca
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/docker/compose/compare/v5.6.1...v5.7.0

Changelog: https://github.com/docker/compose/releases/tag/v5.7.0
(cherry picked from commit 9d4b1e658fce08f3e1dc8f0a7400cecc27fec316)
---
 pkgs/by-name/do/docker-compose/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/docker-compose/package.nix b/pkgs/by-name/do/docker-compose/package.nix
index 82186564908b..c7d48b564414 100644
--- a/pkgs/by-name/do/docker-compose/package.nix
+++ b/pkgs/by-name/do/docker-compose/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "docker-compose";
-  version = "5.6.1";
+  version = "5.7.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "docker";
     repo = "compose";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ytWNGOs7tWDEFXBU0OuldyCHM0Qr+1PKbYc9hYe9w10=";
+    hash = "sha256-GMXHVWZaJ/fx/jhe3HOkLaKIRHvjiUvlrq9/FrWde6M=";
   };
 
-  vendorHash = "sha256-ErD+4a2U+Zl+egI1O3sjXetfKGCw9xbZ+w8MRyttK3o=";
+  vendorHash = "sha256-FWTZtRToK47uii081j9PeW+Jkjd4kMTL3sU6FNH8OAg=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
