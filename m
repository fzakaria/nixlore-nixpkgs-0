From: "Ortley" <ortley@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ace-of-penguins: fix .desktop Exec path
Date: Thu, 15 Oct 2026 16:35:42 +0000
Message-ID: <574522.patch.2d56e9d91e3d@nixpkgs.nixlore.dev>
In-Reply-To: <574522@nixpkgs.nixlore.dev>
References: <574522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574522/commits/2d56e9d91e3db4ac349a9ea0f1a5a09b18543b9d
X-GitHub-Login: Ortley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/ace-of-penguins/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ac/ace-of-penguins/package.nix b/pkgs/by-name/ac/ace-of-penguins/package.nix
index 1f552e78cf05..8c8bee96de61 100644
--- a/pkgs/by-name/ac/ace-of-penguins/package.nix
+++ b/pkgs/by-name/ac/ace-of-penguins/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     let
       generateItem = gameName: {
         name = "ace-of-penguins-${gameName}";
-        exec = "${placeholder "out"}/bin/${gameName}";
+        exec = gameName;
         comment = "Ace of Penguins ${gameName} Card Game";
         desktopName = gameName;
         genericName = gameName;
