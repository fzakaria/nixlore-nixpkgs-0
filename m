From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] nebula: 1.10.2 -> 1.10.3
Date: Mon, 09 Feb 2026 10:41:46 +0000
Message-ID: <488690.patch.2c3bc17a05f8@nixpkgs.nixlore.dev>
In-Reply-To: <488690@nixpkgs.nixlore.dev>
References: <488690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488690/commits/2c3bc17a05f875d7fb898d701e9216054666cfcf
X-GitHub-Login: felix-hedenstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/slackhq/nebula/blob/v1.10.3/CHANGELOG.md
(cherry picked from commit 87b0c53ad95b87946f868eeebf255c6161d86047)
---
 pkgs/by-name/ne/nebula/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nebula/package.nix b/pkgs/by-name/ne/nebula/package.nix
index 45d811e017fd..6da5b357363e 100644
--- a/pkgs/by-name/ne/nebula/package.nix
+++ b/pkgs/by-name/ne/nebula/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "nebula";
-  version = "1.10.2";
+  version = "1.10.3";
 
   src = fetchFromGitHub {
     owner = "slackhq";
     repo = "nebula";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hDszl6//hFVK79dadz6mBuYMRvwDUerUkPvzD5AcvfA=";
+    hash = "sha256-sF/NZpBxbJWHTjx6Nuv7WHgUqhYbBq2/g7nB3wxNDHg=";
   };
 
-  vendorHash = "sha256-CNYBqslUXJf3Nls3Lu6PbABhT9wTbIfBZxFkiUW59Kk=";
+  vendorHash = "sha256-zzYywNbeccW4Ujig20oBUZsJBQFvCIkCNOuBMxGxaqE=";
 
   subPackages = [
     "cmd/nebula"
