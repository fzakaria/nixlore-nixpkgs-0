From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: 0.40.0 -> 0.40.2
Date: Fri, 09 Oct 2026 21:04:40 +0000
Message-ID: <572244.patch.a19c8e5b46e6@nixpkgs.nixlore.dev>
In-Reply-To: <572244@nixpkgs.nixlore.dev>
References: <572244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572244/commits/a19c8e5b46e6ac6fea1dad2ec8383628d4a636fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 570db5e10c2a..3d49dd269042 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -152,13 +152,13 @@ let
 in
 goBuild (finalAttrs: {
   pname = "ollama";
-  version = "0.40.0";
+  version = "0.40.2";
 
   src = fetchFromGitHub {
     owner = "ollama";
     repo = "ollama";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gXZesTw+MaVcdpmJlmpJ7y3wnnUEH/Tvdn8KNYw7E1o=";
+    hash = "sha256-ZpXZqA1V8R1odm9nATeZZ3jsmNT30q4kbS68/r5n3y8=";
   };
 
   vendorHash = "sha256-QBwZKRnmLUHQNSx5oqE9AbMINE8PP5TVJncG9nzQryI=";
