From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rehex: 0.64.0 -> 0.65.0
Date: Wed, 09 Dec 2026 07:57:44 +0000
Message-ID: <599730.patch.67eb03971c77@nixpkgs.nixlore.dev>
In-Reply-To: <599730@nixpkgs.nixlore.dev>
References: <599730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599730/commits/67eb03971c77cf10a6103c913dad504e4b2fb4d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rehex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/rehex/package.nix b/pkgs/by-name/re/rehex/package.nix
index 7005636bf280..1a5842dc68e9 100644
--- a/pkgs/by-name/re/rehex/package.nix
+++ b/pkgs/by-name/re/rehex/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rehex";
-  version = "0.64.0";
+  version = "0.65.0";
 
   src = fetchFromGitHub {
     owner = "solemnwarning";
     repo = "rehex";
     tag = finalAttrs.version;
-    hash = "sha256-X68wcKXtjHF8IaDM7qYEDFwxJwqG0cvpvSvyIgMd8kA=";
+    hash = "sha256-oy3OuE6D6DDJdLE0Vc2r3aGpB35YhKn/aK+md7LEASU=";
   };
 
   nativeBuildInputs = [
