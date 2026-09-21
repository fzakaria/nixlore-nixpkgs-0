From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphviz-nox: 15.1.1 -> 16.1.0
Date: Mon, 21 Sep 2026 12:51:42 +0000
Message-ID: <565529.patch.4eaa44306065@nixpkgs.nixlore.dev>
In-Reply-To: <565529@nixpkgs.nixlore.dev>
References: <565529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565529/commits/4eaa44306065af2fe6ad0fa6e67b57cde9e9e213
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphviz/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/graphviz/package.nix b/pkgs/by-name/gr/graphviz/package.nix
index 9af4534b9e97..dfd8fa7eedbf 100644
--- a/pkgs/by-name/gr/graphviz/package.nix
+++ b/pkgs/by-name/gr/graphviz/package.nix
@@ -40,13 +40,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "graphviz";
-  version = "15.1.1";
+  version = "16.1.0";
 
   src = fetchFromGitLab {
     owner = "graphviz";
     repo = "graphviz";
     tag = finalAttrs.version;
-    hash = "sha256-nDuLQfYu0fzJXS8/oH6Bv9gGuLK+FwwgbPQE+nVKelw=";
+    hash = "sha256-0Qs1+4aHnykySVWi/vozvq5E3ojoAf75/SFTCqbYKJA=";
   };
 
   nativeBuildInputs = [
