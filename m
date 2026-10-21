From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anyrun: 26.6.1 -> 26.10.0
Date: Wed, 21 Oct 2026 19:41:20 +0000
Message-ID: <576971.patch.ae83a3abd21b@nixpkgs.nixlore.dev>
In-Reply-To: <576971@nixpkgs.nixlore.dev>
References: <576971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576971/commits/ae83a3abd21b34032868916f3e5b1e54d6ecd35b
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anyrun-org/anyrun/releases/tag/v26.10.0
Diff: https://github.com/anyrun-org/anyrun/compare/v26.6.1...v26.10.0
---
 pkgs/by-name/an/anyrun/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anyrun/package.nix b/pkgs/by-name/an/anyrun/package.nix
index 2ebe245b95a4..ee796cb4c86d 100644
--- a/pkgs/by-name/an/anyrun/package.nix
+++ b/pkgs/by-name/an/anyrun/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "anyrun";
-  version = "26.6.1";
+  version = "26.10.0";
 
   src = fetchFromGitHub {
     owner = "anyrun-org";
     repo = "anyrun";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+Fx+JfSboBk8KKVgmaMKDKvMe9c3WC+7RKYjnpvMVpg=";
+    hash = "sha256-D1keVdbuuX6qM/tH8XRDPGv610oEvPKo9OhaHFluCFQ=";
   };
 
-  cargoHash = "sha256-NHWKgLvILeXVLyKxfm/uWxb2mwb1wM6Utw9vPlUPYaI=";
+  cargoHash = "sha256-O37p+CCba7b29QDdXvkUQD2Nt3dsv+sv3waZMHpPMYY=";
 
   enableParallelBuilding = true;
   doCheck = true;
