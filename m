From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] hunspellDicts: rev -> tag
Date: Mon, 20 Oct 2025 18:39:01 +0000
Message-ID: <453947.patch.c0c08508880a@nixpkgs.nixlore.dev>
In-Reply-To: <453947@nixpkgs.nixlore.dev>
References: <453947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453947/commits/c0c08508880a65f190195c2295a85aae44517b06
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/dictionaries.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index a775939cf0c6..93ea99a37b97 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -83,7 +83,7 @@ let
         src = fetchFromGitHub {
           owner = "sbosio";
           repo = "rla-es";
-          rev = "v${finalAttrs.version}";
+          tag = "v${finalAttrs.version}";
           hash = "sha256-oGnxOGHzDogzUMZESydIxRTbq9Dmd03flwHx16AK1yk=";
         };
 
@@ -494,7 +494,7 @@ let
         src = fetchFromGitHub {
           owner = "LibreOffice";
           repo = "dictionaries";
-          rev = "libreoffice-${finalAttrs.version}";
+          tag = "libreoffice-${finalAttrs.version}";
           hash = "sha256-w/iD26CfTLCMnYPxN1awkN911WOG6qMTRZwdmx9Y5JM=";
         };
 
@@ -1077,7 +1077,7 @@ rec {
     src = fetchFromGitHub {
       owner = "OpenTaal";
       repo = "opentaal-hunspell";
-      rev = finalAttrs.version;
+      tag = finalAttrs.version;
       hash = "sha256-/rYufNGkXWH7UQDa8ZI55JtP9LM+0j7Pad8zm2tFqko=";
     };
 
@@ -1368,7 +1368,7 @@ rec {
     src = fetchFromGitHub {
       owner = "spellcheck-ko";
       repo = "hunspell-dict-ko";
-      rev = finalAttrs.version;
+      tag = finalAttrs.version;
       hash = "sha256-eHuNppqB536wHXftzDghpB3cM9CNFKW1z8f0SNkEiD8=";
     };
 
