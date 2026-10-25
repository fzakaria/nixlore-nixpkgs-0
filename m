From: "xqtc" <tila@heroin.trade>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ziglint: 0.7.0 -> 0.7.1
Date: Sun, 25 Oct 2026 21:05:25 +0000
Message-ID: <578977.patch.4d5149c4f4be@nixpkgs.nixlore.dev>
In-Reply-To: <578977@nixpkgs.nixlore.dev>
References: <578977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578977/commits/4d5149c4f4beec78d312f4403e121374a3fe109d
X-GitHub-Login: xqtc161
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
