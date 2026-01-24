From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] languagetool: set meta.mainProgram explicitly
Date: Sat, 24 Jan 2026 01:53:37 +0000
Message-ID: <483238.patch.fc61e388c34c@nixpkgs.nixlore.dev>
In-Reply-To: <483238@nixpkgs.nixlore.dev>
References: <483238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483238/commits/fc61e388c34cbf1a1f4f1d545fc2928f6e31230d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/languagetool/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/la/languagetool/package.nix b/pkgs/by-name/la/languagetool/package.nix
index b97161cf4fe6..544ee8ecce7a 100644
--- a/pkgs/by-name/la/languagetool/package.nix
+++ b/pkgs/by-name/la/languagetool/package.nix
@@ -44,5 +44,6 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ edwtjo ];
     platforms = jre.meta.platforms;
     description = "Proofreading program for English, French German, Polish, and more";
+    mainProgram = "languagetool";
   };
 }
