From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ziglint: 0.7.1 -> 0.8.0
Date: Tue, 03 Nov 2026 09:23:20 +0000
Message-ID: <582603.patch.a0b477b58ae3@nixpkgs.nixlore.dev>
In-Reply-To: <582603@nixpkgs.nixlore.dev>
References: <582603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582603/commits/a0b477b58ae31aa1fdb8998cedf8bde7b6dcdb95
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 691406a2f6394f573fa07c775d89c2e26b7b7153)
---
 pkgs/by-name/zi/ziglint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/ziglint/package.nix b/pkgs/by-name/zi/ziglint/package.nix
index 78dbda118c94..6edba4406883 100644
--- a/pkgs/by-name/zi/ziglint/package.nix
+++ b/pkgs/by-name/zi/ziglint/package.nix
@@ -11,13 +11,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ziglint";
-  version = "0.7.1";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "rockorager";
     repo = "ziglint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LuLiJSvqDfWp3UQxTO5qvoHSb8cjWVCQC6A2uRZ9vuI=";
+    hash = "sha256-fSxmXLqtdqr6t8WFGs5hxGIQkkTAkdJezU8dFjs2X74=";
   };
 
   postPatch = ''
