From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozcdic-ut-jawiki: 0-unstable-2026-10-02 -> 0-unstable-2026-11-03
Date: Tue, 24 Nov 2026 07:02:42 +0000
Message-ID: <592451.patch.45c529cecd83@nixpkgs.nixlore.dev>
In-Reply-To: <592451@nixpkgs.nixlore.dev>
References: <592451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592451/commits/45c529cecd83161e516a99f3a316c9af2efcadb4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozcdic-ut-jawiki/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mozcdic-ut-jawiki/package.nix b/pkgs/by-name/mo/mozcdic-ut-jawiki/package.nix
index 6cf95a3782a6..cd8e072ba11b 100644
--- a/pkgs/by-name/mo/mozcdic-ut-jawiki/package.nix
+++ b/pkgs/by-name/mo/mozcdic-ut-jawiki/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mozcdic-ut-jawiki";
-  version = "0-unstable-2026-10-02";
+  version = "0-unstable-2026-11-03";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "mozcdic-ut-jawiki";
-    rev = "57af6adefedab262c295c4bfff71a89902cbe05c";
-    hash = "sha256-UFyk0rjp+G4zGIdQy+qemg8K86XJH7WU0LcPBZbk/5I=";
+    rev = "cd3c637e2e41042da3d66e6268891d619eb8951f";
+    hash = "sha256-q9S7K1rcy1qvJ3VRLt7To79eb/xzbUjNrbpbnBmTMmc=";
   };
 
   installPhase = ''
