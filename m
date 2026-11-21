From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manifest-tool: 2.2.2 -> 2.2.3
Date: Sat, 21 Nov 2026 00:48:52 +0000
Message-ID: <591104.patch.8270e6a04806@nixpkgs.nixlore.dev>
In-Reply-To: <591104@nixpkgs.nixlore.dev>
References: <591104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591104/commits/8270e6a048064e9fe9f0d77beb4fe5938e37d523
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manifest-tool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/manifest-tool/package.nix b/pkgs/by-name/ma/manifest-tool/package.nix
index 72a6fa441ffc..808abbc2e829 100644
--- a/pkgs/by-name/ma/manifest-tool/package.nix
+++ b/pkgs/by-name/ma/manifest-tool/package.nix
@@ -10,14 +10,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "manifest-tool";
-  version = "2.2.2";
+  version = "2.2.3";
   modRoot = "v2";
 
   src = fetchFromGitHub {
     owner = "estesp";
     repo = "manifest-tool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hY+cNGjNWPlJAyOBdc5P52M3Ab6wpn7wEDLUbBz8ogk=";
+    hash = "sha256-tpran0b8R25r8KIj8muueD1zBA1ToPBJH/OD5yBzl60=";
     leaveDotGit = true;
     postFetch = ''
       git -C $out rev-parse HEAD > $out/.git-revision
