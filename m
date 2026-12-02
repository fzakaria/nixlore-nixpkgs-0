From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polkadot: 2609-2 -> 2611
Date: Wed, 02 Dec 2026 05:47:33 +0000
Message-ID: <596438.patch.8568edaaa5f2@nixpkgs.nixlore.dev>
In-Reply-To: <596438@nixpkgs.nixlore.dev>
References: <596438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596438/commits/8568edaaa5f2e44cb0666d49511e0b236ab2bec5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polkadot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/polkadot/package.nix b/pkgs/by-name/po/polkadot/package.nix
index 4daa5d37edd5..a1bdf12a9033 100644
--- a/pkgs/by-name/po/polkadot/package.nix
+++ b/pkgs/by-name/po/polkadot/package.nix
@@ -16,13 +16,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "polkadot";
-  version = "2609-2";
+  version = "2611";
 
   src = fetchFromGitHub {
     owner = "paritytech";
     repo = "polkadot-sdk";
     rev = "polkadot-stable${finalAttrs.version}";
-    hash = "sha256-kXMJWznzWwneC7h23i3WdFzLRHSP8rwyE5Iox4G3MPk=";
+    hash = "sha256-CFumZMY9XJ3HD6tRb5jfCcvRmmP2Hm0BWPNgBo0I4uw=";
 
     # the build process of polkadot requires a .git folder in order to determine
     # the git commit hash that is being built and add it to the version string.
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rm .git_commit
   '';
 
-  cargoHash = "sha256-Ia4AN9XamXvBEN3q7LZASoPAD7dhnhgz2Sl8Swmmmo8=";
+  cargoHash = "sha256-8tzcCbo0J8vE+5+ZJ/peuqiqXBK+puhVvncWksNg50M=";
 
   buildType = "production";
   buildAndTestSubdir = "polkadot";
