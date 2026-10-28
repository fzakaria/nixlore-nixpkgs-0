From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-igitt: 0.2.0 -> 0.2.1
Date: Wed, 28 Oct 2026 13:05:34 +0000
Message-ID: <580043.patch.6071be9e404a@nixpkgs.nixlore.dev>
In-Reply-To: <580043@nixpkgs.nixlore.dev>
References: <580043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580043/commits/6071be9e404a818b83803ad638006d5c0fd2a55a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-igitt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-igitt/package.nix b/pkgs/by-name/gi/git-igitt/package.nix
index 39c2b3308a30..f9cd3bee54df 100644
--- a/pkgs/by-name/gi/git-igitt/package.nix
+++ b/pkgs/by-name/gi/git-igitt/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "git-igitt";
-  version = "0.2.0";
+  version = "0.2.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "git-bahn";
     repo = "git-igitt";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ge4QheY9dEqU4ndYJcO11TPvVwSuL7/RK6WIakHrV7c=";
+    hash = "sha256-3heVYUe9bAApkZVMM0uAj54X6Hx0lvs7sx4bIJ0elJw=";
   };
 
-  cargoHash = "sha256-XopYsa//QKeXh9yQbqLnbhxj//Umbt5Rm4XSHkAlBuc=";
+  cargoHash = "sha256-0LH7CVeXxyRXcyCS5NZ0b5Gst5AHsF/4wF7hcOppNxI=";
 
   nativeBuildInputs = [ pkg-config ];
 
