From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monophony: 3.4.2 -> 4.1.0
Date: Thu, 23 Oct 2025 08:10:23 +0000
Message-ID: <454815.patch.4b0fb746347c@nixpkgs.nixlore.dev>
In-Reply-To: <454815@nixpkgs.nixlore.dev>
References: <454815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454815/commits/4b0fb746347c327b95758dd2d20d137c2b4fd3ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monophony/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
index d18fa37612ce..d9d9d025e7c6 100644
--- a/pkgs/by-name/mo/monophony/package.nix
+++ b/pkgs/by-name/mo/monophony/package.nix
@@ -12,14 +12,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "monophony";
-  version = "3.4.2";
+  version = "4.1.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "zehkira";
     repo = "monophony";
     rev = "v${version}";
-    hash = "sha256-D/3yJ1KIXF1rv8iH4+HvfD6N94LzkZGRippZj8nk1nQ=";
+    hash = "sha256-DYev9Gh7Lz7uQy2cuhtvalhe50jeguRewgIpp+eCREo=";
   };
 
   sourceRoot = "${src.name}/source";
