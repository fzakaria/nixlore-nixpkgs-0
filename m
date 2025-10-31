From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nsf-ordlista: unstable-2023-08-20 -> 2025
Date: Fri, 31 Oct 2025 15:06:47 +0000
Message-ID: <457269.patch.9e062ae093c2@nixpkgs.nixlore.dev>
In-Reply-To: <457269@nixpkgs.nixlore.dev>
References: <457269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457269/commits/9e062ae093c2ca9e3d37a326a226c46a69a84982
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/nsf-ordlista/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ns/nsf-ordlista/package.nix b/pkgs/by-name/ns/nsf-ordlista/package.nix
index 3f9cf7822cce..32f3f63943c9 100644
--- a/pkgs/by-name/ns/nsf-ordlista/package.nix
+++ b/pkgs/by-name/ns/nsf-ordlista/package.nix
@@ -5,22 +5,22 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "nsf-ordlista";
-  version = "unstable-2023-08-20";
+  version = "2025";
   src = fetchzip {
-    url = "https://www2.scrabbleforbundet.no/wp-content/uploads/2023/08/nsf2023.zip";
-    hash = "sha256-bcVqZ2yPHurl6sRNgeLNAyyR8WR9ewmtn85Xuw/rZ3s=";
+    url = "https://www2.scrabbleforbundet.no/wp-content/uploads/2025/09/nsf2025.zip";
+    hash = "sha256-dqfHjD7F/lVR/n7NSzzYlLz3suE96JsUCPlpf/kCUew=";
   };
 
   installPhase = ''
     runHook preInstall
-    install -Dm444 nsf2023.txt $out/share/wordlists/nsf.txt
+    install -Dm444 nsf2025.txt $out/share/wordlists/nsf.txt
     runHook postInstall
   '';
 
   meta = {
     description = "Wordlist from the Norwegian Scrabble Federation";
     homepage = "https://www2.scrabbleforbundet.no/";
-    downloadPage = "https://www2.scrabbleforbundet.no/?p=4881#more-4881";
+    downloadPage = "https://www2.scrabbleforbundet.no/?p=5127";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ h7x4 ];
     platforms = lib.platforms.all;
