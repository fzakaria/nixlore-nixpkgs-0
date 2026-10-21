From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ziglint: 0.6.2 -> 0.7.0
Date: Wed, 21 Oct 2026 16:01:37 +0000
Message-ID: <576899.patch.fcd26ce053da@nixpkgs.nixlore.dev>
In-Reply-To: <576899@nixpkgs.nixlore.dev>
References: <576899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576899/commits/fcd26ce053da2b7cfbdac1c15ae900adee4ef607
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d6d3246968098809156fbe8f45bc1faf0472156c)
---
 pkgs/by-name/zi/ziglint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/ziglint/package.nix b/pkgs/by-name/zi/ziglint/package.nix
index c6a93e12b913..f02d94d348d8 100644
--- a/pkgs/by-name/zi/ziglint/package.nix
+++ b/pkgs/by-name/zi/ziglint/package.nix
@@ -11,13 +11,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ziglint";
-  version = "0.6.2";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "rockorager";
     repo = "ziglint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x6Ws83fg/9KAkTucgUpMI+PZ6BwkOCOHk9sFnyZZmrk=";
+    hash = "sha256-kPzTcEU0ip8zHDg6oa90O0jnLl315Qcm3jq5wvx7Zvk=";
   };
 
   postPatch = ''
