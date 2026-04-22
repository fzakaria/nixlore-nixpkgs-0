From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] texmaker: drop markuskowa as maintainer
Date: Wed, 22 Apr 2026 19:45:00 +0000
Message-ID: <512498.patch.cd5915a4547e@nixpkgs.nixlore.dev>
In-Reply-To: <512498@nixpkgs.nixlore.dev>
References: <512498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512498/commits/cd5915a4547ee428a42158632066498e739b1d17
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/texmaker/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/te/texmaker/package.nix b/pkgs/by-name/te/texmaker/package.nix
index 48dcf789d60e..4df5ba4a9a23 100644
--- a/pkgs/by-name/te/texmaker/package.nix
+++ b/pkgs/by-name/te/texmaker/package.nix
@@ -55,7 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       cfouche
-      markuskowa
     ];
     mainProgram = "texmaker";
   };
