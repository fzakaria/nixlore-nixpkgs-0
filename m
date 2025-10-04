From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] ocamlPackages.taglib: make use of lib.licenses
Date: Sat, 04 Oct 2025 14:58:43 +0000
Message-ID: <448555.patch.6a490d7941da@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/6a490d7941da9970993e9df4f772b225eb82787e
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/taglib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/taglib/default.nix b/pkgs/development/ocaml-modules/taglib/default.nix
index ca0a47a356b0..8492f5cbfcf5 100644
--- a/pkgs/development/ocaml-modules/taglib/default.nix
+++ b/pkgs/development/ocaml-modules/taglib/default.nix
@@ -33,7 +33,7 @@ buildDunePackage rec {
     description = "Bindings for the taglib library which provides functions for reading tags in headers of audio files";
     license = with licenses; [
       lgpl21Plus
-      "link-exception"
+      ocamlLgplLinkingException
     ]; # GNU Library Public License 2 Linking Exception
     maintainers = with maintainers; [ dandellion ];
   };
