From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphviz: 15.1.1 -> 16.1.2
Date: Sat, 05 Sep 2026 08:41:23 +0000
Message-ID: <560141.patch.71668604eb8e@nixpkgs.nixlore.dev>
In-Reply-To: <560141@nixpkgs.nixlore.dev>
References: <560141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560141/commits/71668604eb8e638938872955f4a63c4e111d159e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphviz/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/graphviz/package.nix b/pkgs/by-name/gr/graphviz/package.nix
index 9af4534b9e97..ca6e02d87661 100644
--- a/pkgs/by-name/gr/graphviz/package.nix
+++ b/pkgs/by-name/gr/graphviz/package.nix
@@ -40,13 +40,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "graphviz";
-  version = "15.1.1";
+  version = "16.1.2";
 
   src = fetchFromGitLab {
     owner = "graphviz";
     repo = "graphviz";
     tag = finalAttrs.version;
-    hash = "sha256-nDuLQfYu0fzJXS8/oH6Bv9gGuLK+FwwgbPQE+nVKelw=";
+    hash = "sha256-iT5d8w0LYmR28qvvBvkuD0miYvp/EhxmstEvmSiSPPk=";
   };
 
   nativeBuildInputs = [
