From: "Vonfry" <dev@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fcitx5-skk: 5.1.10 -> 5.1.11
Date: Tue, 08 Sep 2026 13:06:03 +0000
Message-ID: <561256.patch.07be485ad1d0@nixpkgs.nixlore.dev>
In-Reply-To: <561256@nixpkgs.nixlore.dev>
References: <561256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561256/commits/07be485ad1d0306f7157270878addc71886c8b7c
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fcitx/fcitx5-skk/compare/5.1.10...5.1.11
---
 pkgs/by-name/fc/fcitx5-skk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-skk/package.nix b/pkgs/by-name/fc/fcitx5-skk/package.nix
index 32b7c95e56e3..1e0bfe2447ca 100644
--- a/pkgs/by-name/fc/fcitx5-skk/package.nix
+++ b/pkgs/by-name/fc/fcitx5-skk/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fcitx5-skk";
-  version = "5.1.10";
+  version = "5.1.11";
 
   src = fetchFromGitHub {
     owner = "fcitx";
     repo = pname;
     rev = version;
-    hash = "sha256-4ApXom3SDwlT55lj0q3u5wBmKRGAzJCvpx1H30z3Ubo=";
+    hash = "sha256-DM0QNAgXnzOhrcNsnBPdI6hrKejMxPbYZCK+yaFqVPA=";
   };
 
   nativeBuildInputs = [
