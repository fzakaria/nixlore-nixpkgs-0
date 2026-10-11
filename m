From: "ABHILASH MADDINENI" <214151262+MrAbhi19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Surelog: 1.86 -> 1.87
Date: Sun, 11 Oct 2026 11:15:03 +0000
Message-ID: <572774.patch.eb0e6fac1ff8@nixpkgs.nixlore.dev>
In-Reply-To: <572774@nixpkgs.nixlore.dev>
References: <572774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572774/commits/eb0e6fac1ff80bf9934eb74e8d09ae23c7715653
X-GitHub-Login: MrAbhi19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surelog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/surelog/package.nix b/pkgs/by-name/su/surelog/package.nix
index 81ed06ece3ca..7847262e6cb8 100644
--- a/pkgs/by-name/su/surelog/package.nix
+++ b/pkgs/by-name/su/surelog/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "surelog";
-  version = "1.86";
+  version = "1.87";
 
   src = fetchFromGitHub {
     owner = "chipsalliance";
     repo = "surelog";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EEhaYimyzOgQB7dxbbTfsa7APC6SlFkz9ah9BLcKDq4=";
+    hash = "sha256-GnaLth2lnH6pCYZYbwsVpREgoGU0SVeDVltqnqBrwkw=";
     fetchSubmodules = false; # we use all dependencies from nix
   };
 
