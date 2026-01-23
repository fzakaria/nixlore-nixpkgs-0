From: "EloToJaa" <elotoja@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] better-context: repo name & sourceProvenance
Date: Fri, 23 Jan 2026 09:51:26 +0000
Message-ID: <482995.patch.45ddf607791c@nixpkgs.nixlore.dev>
In-Reply-To: <482995@nixpkgs.nixlore.dev>
References: <482995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482995/commits/45ddf607791ca6f7199db2943a131c877996725b
X-GitHub-Login: EloToJaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/better-context/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/better-context/package.nix b/pkgs/by-name/be/better-context/package.nix
index 84b3fbe8801b..53b658c05834 100644
--- a/pkgs/by-name/be/better-context/package.nix
+++ b/pkgs/by-name/be/better-context/package.nix
@@ -14,7 +14,7 @@ let
 
   src = fetchFromGitHub {
     owner = "davis7dotsh";
-    repo = pname;
+    repo = "better-context";
     tag = "v${version}";
     hash = "sha256-N8fZBnA7HGz89Oj3cnjEMCd3koo/Dm07yoeUTlRGlyI=";
   };
@@ -151,7 +151,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/davis7dotsh/better-context";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ EloToJaa ];
-    sourceProvenance = with lib.sourceTypes; [ fromSource ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
