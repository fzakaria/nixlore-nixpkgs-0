From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magic-vlsi: 8.3.703 -> 8.3.709
Date: Sat, 28 Nov 2026 15:29:56 +0000
Message-ID: <594606.patch.111544852c33@nixpkgs.nixlore.dev>
In-Reply-To: <594606@nixpkgs.nixlore.dev>
References: <594606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594606/commits/111544852c33720d7bfbbcfb9571e1da646b327a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magic-vlsi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/magic-vlsi/package.nix b/pkgs/by-name/ma/magic-vlsi/package.nix
index 6c9874287d14..81f89283dfe2 100644
--- a/pkgs/by-name/ma/magic-vlsi/package.nix
+++ b/pkgs/by-name/ma/magic-vlsi/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "magic-vlsi";
-  version = "8.3.703";
+  version = "8.3.709";
 
   src = fetchFromGitHub {
     owner = "RTimothyEdwards";
     repo = "magic";
     tag = finalAttrs.version;
-    hash = "sha256-2be38JKFu7V4d9ST/A62CMnNitmeGI1pu1lyWS4bZpQ=";
+    hash = "sha256-9cX28Ik/KKwWYArMdWuXqJNg5EKkePQ8dowuFGZgMrY=";
     leaveDotGit = true;
   };
 
