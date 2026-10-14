From: "Dmitry Skibitsky" <dmitryskibitsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotifast: 0.13.1 -> 0.13.2
Date: Wed, 14 Oct 2026 19:13:11 +0000
Message-ID: <574108.patch.b2f84c77b30b@nixpkgs.nixlore.dev>
In-Reply-To: <574108@nixpkgs.nixlore.dev>
References: <574108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574108/commits/b2f84c77b30b17e3b86242319b2b20eb11e68900
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/crmne/spotifast/releases/tag/v0.13.2

Assisted-by: Claude Sonnet 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/sp/spotifast/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spotifast/package.nix b/pkgs/by-name/sp/spotifast/package.nix
index d9c5ebf066d7..a5728421c4e1 100644
--- a/pkgs/by-name/sp/spotifast/package.nix
+++ b/pkgs/by-name/sp/spotifast/package.nix
@@ -37,7 +37,7 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "spotifast";
-  version = "0.13.1";
+  version = "0.13.2";
 
   __structuredAttrs = true;
 
@@ -45,10 +45,10 @@ rustPlatform.buildRustPackage rec {
     owner = "crmne";
     repo = "spotifast";
     tag = "v${version}";
-    hash = "sha256-hriTJFkmL8evY1BtilPP8m642dv6NbOURKk6ORydkyM=";
+    hash = "sha256-hLfEzRKtEiLQH8AQ/ZFCUYhin7tkrKbUfNVQ+WtP+FU=";
   };
 
-  cargoHash = "sha256-FFlzXvvvae4azpOtVXD+zckwHH/9Bkckb4gSaUcO2jI=";
+  cargoHash = "sha256-IUUYCJNOPMGSvwCybroPMlEGvTiXM7eJ4Rkga4zFpjs=";
 
   # projectm-sys only searches lib, while CMake may otherwise install to lib64.
   postPatch = ''
