From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] anyrun: 25.12.0 -> 26.6.1
Date: Tue, 09 Jun 2026 16:12:46 +0000
Message-ID: <529994.patch.c76ef019d93c@nixpkgs.nixlore.dev>
In-Reply-To: <529994@nixpkgs.nixlore.dev>
References: <529994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529994/commits/c76ef019d93caaa320ba6d9b25fe1b2a8ce3faca
X-GitHub-Login: MBanucu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
- https://github.com/anyrun-org/anyrun/releases/tag/v26.6.0
- https://github.com/anyrun-org/anyrun/releases/tag/v26.6.1

Diff: https://github.com/anyrun-org/anyrun/compare/v25.12.0...v26.6.1
---
 pkgs/by-name/an/anyrun/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anyrun/package.nix b/pkgs/by-name/an/anyrun/package.nix
index 65cf9d4ee3dc..7d42d27c849a 100644
--- a/pkgs/by-name/an/anyrun/package.nix
+++ b/pkgs/by-name/an/anyrun/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "anyrun";
-  version = "25.12.0";
+  version = "26.6.1";
 
   src = fetchFromGitHub {
     owner = "anyrun-org";
     repo = "anyrun";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KEEJLERvo04AsPo/SWHFJUmHaGGOVjUoGwA9e8GVIQQ=";
+    hash = "sha256-+Fx+JfSboBk8KKVgmaMKDKvMe9c3WC+7RKYjnpvMVpg=";
   };
 
-  cargoHash = "sha256-IDrDgmksDdKw5JYY/kw+CCEIDJ6S2KARxUDSul713pw=";
+  cargoHash = "sha256-NHWKgLvILeXVLyKxfm/uWxb2mwb1wM6Utw9vPlUPYaI=";
 
   strictDeps = true;
   enableParallelBuilding = true;
