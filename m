From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadowenv: 3.5.1 -> 3.5.2
Date: Thu, 08 Oct 2026 00:56:48 +0000
Message-ID: <571568.patch.1133abe63c21@nixpkgs.nixlore.dev>
In-Reply-To: <571568@nixpkgs.nixlore.dev>
References: <571568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571568/commits/1133abe63c21012c6cb7f444192ab3935f03e3ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadowenv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shadowenv/package.nix b/pkgs/by-name/sh/shadowenv/package.nix
index 63862f4121c6..aefbbd25abb9 100644
--- a/pkgs/by-name/sh/shadowenv/package.nix
+++ b/pkgs/by-name/sh/shadowenv/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "shadowenv";
-  version = "3.5.1";
+  version = "3.5.2";
 
   src = fetchFromGitHub {
     owner = "Shopify";
     repo = "shadowenv";
     rev = finalAttrs.version;
-    hash = "sha256-1LsOt0+jF00EEDLALXZhrKpLTpoNINgh23OevK0KztM=";
+    hash = "sha256-I0Bd/c4EUBlfz6zyaoc2IPRS4oDijw5SAt81o/fb9WY=";
   };
 
-  cargoHash = "sha256-995toHrVVEZ/24ZgEWcgXwz0AFVPdXmylKiEimEBwNQ=";
+  cargoHash = "sha256-oV8Tkp6PxzrBK4LB2II4GzjrpSN1Z4ku1nt/IzRvS08=";
 
   nativeBuildInputs = [ installShellFiles ];
 
