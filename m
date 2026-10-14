From: "Nader Hajlaoui" <hajlaoui.nader@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] converseen: 0.15.2.8 -> 0.15.2.9
Date: Wed, 14 Oct 2026 17:31:14 +0000
Message-ID: <574075.patch.1848041ce9e3@nixpkgs.nixlore.dev>
In-Reply-To: <574075@nixpkgs.nixlore.dev>
References: <574075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574075/commits/1848041ce9e3632799e535c8c20a995d63a88853
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/converseen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/converseen/package.nix b/pkgs/by-name/co/converseen/package.nix
index f599d05f23fc..944af01cfc74 100644
--- a/pkgs/by-name/co/converseen/package.nix
+++ b/pkgs/by-name/co/converseen/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "converseen";
-  version = "0.15.2.8";
+  version = "0.15.2.9";
 
   src = fetchFromGitHub {
     owner = "Faster3ck";
     repo = "Converseen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YodeOYe4fMOjQ+jrUo0PVdcEvOktZ+MCK+g8ZpIFczI=";
+    hash = "sha256-i1jLobCLnLZ+URPqFZWZhXnPY1a2mUDruaQFyRl9zgw=";
   };
 
   strictDeps = true;
