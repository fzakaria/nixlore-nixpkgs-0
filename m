From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ggmorse: 0-unstable-2024-05-31 -> 0-unstable-2026-08-24
Date: Sat, 29 Aug 2026 07:47:39 +0000
Message-ID: <557622.patch.d355170c6a4e@nixpkgs.nixlore.dev>
In-Reply-To: <557622@nixpkgs.nixlore.dev>
References: <557622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557622/commits/d355170c6a4e4dbd87191ad18dc6522c5a168e50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gg/ggmorse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gg/ggmorse/package.nix b/pkgs/by-name/gg/ggmorse/package.nix
index e11f6879e877..07f7fff8fb94 100644
--- a/pkgs/by-name/gg/ggmorse/package.nix
+++ b/pkgs/by-name/gg/ggmorse/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation {
   pname = "ggmorse";
-  version = "0-unstable-2024-05-31";
+  version = "0-unstable-2026-08-24";
 
   src = fetchFromGitHub {
     owner = "ggerganov";
     repo = "ggmorse";
-    rev = "8fb433d6cd6a71940f51b5724663ec0c75bf0b62";
-    hash = "sha256-6GhyPhzNNAx1DSomfIfejbnLTckKa7/+VUZhSaGvGtI=";
+    rev = "7b4822a8cfdbb1addfe497f3ae8186f142a4ee79";
+    hash = "sha256-cxWGcMvqUtdgtQUPnqBMaSmACXPg7lx1AgW2cJbUGQQ=";
   };
 
   postPatch = ''
