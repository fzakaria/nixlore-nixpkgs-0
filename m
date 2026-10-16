From: "Dmitry Skibitsky" <dmitryskibitsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotifast: 0.13.2 -> 0.13.3
Date: Fri, 16 Oct 2026 08:12:02 +0000
Message-ID: <574754.patch.6f1c6e459140@nixpkgs.nixlore.dev>
In-Reply-To: <574754@nixpkgs.nixlore.dev>
References: <574754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574754/commits/6f1c6e4591402d765a6043bb6119bc2a481fef35
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/crmne/spotifast/releases/tag/v0.13.3
Diff: https://github.com/crmne/spotifast/compare/v0.13.2...v0.13.3

Assisted-by: Claude Sonnet 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/sp/spotifast/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spotifast/package.nix b/pkgs/by-name/sp/spotifast/package.nix
index a5728421c4e1..1c9051ff9a6b 100644
--- a/pkgs/by-name/sp/spotifast/package.nix
+++ b/pkgs/by-name/sp/spotifast/package.nix
@@ -37,7 +37,7 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "spotifast";
-  version = "0.13.2";
+  version = "0.13.3";
 
   __structuredAttrs = true;
 
@@ -45,10 +45,10 @@ rustPlatform.buildRustPackage rec {
     owner = "crmne";
     repo = "spotifast";
     tag = "v${version}";
-    hash = "sha256-hLfEzRKtEiLQH8AQ/ZFCUYhin7tkrKbUfNVQ+WtP+FU=";
+    hash = "sha256-tYncFZI6m7W+ACj9wizmQUrFktDI3SR9dSQ0uS7iIg0=";
   };
 
-  cargoHash = "sha256-IUUYCJNOPMGSvwCybroPMlEGvTiXM7eJ4Rkga4zFpjs=";
+  cargoHash = "sha256-ztN4srFKTtR78NPQiotOvYcrmPrL9SXo8qWluBs8WmE=";
 
   # projectm-sys only searches lib, while CMake may otherwise install to lib64.
   postPatch = ''
