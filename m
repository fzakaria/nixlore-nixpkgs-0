From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atomgit-cli: 0.7.4 -> 0.7.5
Date: Wed, 09 Dec 2026 09:01:19 +0000
Message-ID: <599753.patch.27a487d16a13@nixpkgs.nixlore.dev>
In-Reply-To: <599753@nixpkgs.nixlore.dev>
References: <599753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599753/commits/27a487d16a13fd823c1010603acc58274ae25002
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a6e61a93de6a1d235d48b63a825360b3d41a4083)
---
 pkgs/by-name/at/atomgit-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/at/atomgit-cli/package.nix b/pkgs/by-name/at/atomgit-cli/package.nix
index 18690c5cc2f2..669b5ba7638e 100644
--- a/pkgs/by-name/at/atomgit-cli/package.nix
+++ b/pkgs/by-name/at/atomgit-cli/package.nix
@@ -17,12 +17,12 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "atomgit-cli";
-  version = "0.7.4";
+  version = "0.7.5";
 
   src = fetchgit {
     url = "https://atomgit.com/hust-open-atom-club/atomgit-cli.git";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-8Q/LvACc3qsPwhCCYrq0LU+ji39KhjZ90qkhGM/v6AQ=";
+    hash = "sha256-StG1smozkl7hLypXoMtaONtzkkPk+0y5D7ZwLzyr0B8=";
   };
 
   vendorHash = "sha256-2YBsLa+pX6+ZAf+kLh2I0FJdbggdC8TBUAOOcoJuhaQ=";
