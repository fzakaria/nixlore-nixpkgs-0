From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netlify-cli: 23.15.0 -> 27.1.1
Date: Wed, 11 Feb 2026 05:50:43 +0000
Message-ID: <489328.patch.41fe316a07f5@nixpkgs.nixlore.dev>
In-Reply-To: <489328@nixpkgs.nixlore.dev>
References: <489328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489328/commits/41fe316a07f53d56d961c660c5b6cc91b6f689b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netlify-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netlify-cli/package.nix b/pkgs/by-name/ne/netlify-cli/package.nix
index 4765aeb9b804..a5c6d171c1f6 100644
--- a/pkgs/by-name/ne/netlify-cli/package.nix
+++ b/pkgs/by-name/ne/netlify-cli/package.nix
@@ -11,13 +11,13 @@
 
 buildNpmPackage rec {
   pname = "netlify-cli";
-  version = "23.15.0";
+  version = "27.1.1";
 
   src = fetchFromGitHub {
     owner = "netlify";
     repo = "cli";
     tag = "v${version}";
-    hash = "sha256-y81VmYt5NDXNcipPY4DIWDICF3a0eETJVQRFRATi1Dk=";
+    hash = "sha256-vuyKCx82VtXizd0QE3VDol01IvpnOgAF1O6XEbR2EuI=";
   };
 
   # Prevent postinstall script from running before package is built
@@ -27,7 +27,7 @@ buildNpmPackage rec {
     touch .git
   '';
 
-  npmDepsHash = "sha256-yKDLaNIofYLsoWvxaZUfY+LyVd/s4NGD+LEmd9Y7CAA=";
+  npmDepsHash = "sha256-VLOjzmqTtBtkal4+M7kXtyj3GqUoRlyr0EJeq9foQmc=";
 
   inherit nodejs;
 
