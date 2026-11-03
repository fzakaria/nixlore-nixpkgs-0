From: "xqtc" <tila@heroin.trade>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] ziglint: 0.7.0 -> 0.7.1
Date: Tue, 03 Nov 2026 22:50:20 +0000
Message-ID: <582862.patch.e309c2bcef0e@nixpkgs.nixlore.dev>
In-Reply-To: <582862@nixpkgs.nixlore.dev>
References: <582862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582862/commits/e309c2bcef0ed00707eefa4fe9787dbc029265f1
X-GitHub-Login: dhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4d5149c4f4beec78d312f4403e121374a3fe109d)
---
 pkgs/by-name/zi/ziglint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/ziglint/package.nix b/pkgs/by-name/zi/ziglint/package.nix
index f02d94d348d8..78dbda118c94 100644
--- a/pkgs/by-name/zi/ziglint/package.nix
+++ b/pkgs/by-name/zi/ziglint/package.nix
@@ -11,13 +11,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ziglint";
-  version = "0.7.0";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "rockorager";
     repo = "ziglint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kPzTcEU0ip8zHDg6oa90O0jnLl315Qcm3jq5wvx7Zvk=";
+    hash = "sha256-LuLiJSvqDfWp3UQxTO5qvoHSb8cjWVCQC6A2uRZ9vuI=";
   };
 
   postPatch = ''
