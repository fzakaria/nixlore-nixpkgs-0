From: "Fijxu" <fijxu@nadeko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] invidious: add fijxu as maintainer
Date: Mon, 31 Aug 2026 19:52:50 +0000
Message-ID: <558518.patch.dfde5222f951@nixpkgs.nixlore.dev>
In-Reply-To: <558518@nixpkgs.nixlore.dev>
References: <558518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558518/commits/dfde5222f951d9485d69f82edfb74afb8b3bf366
X-GitHub-Login: Fijxu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/invidious/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/in/invidious/package.nix b/pkgs/by-name/in/invidious/package.nix
index 96353a25ddf6..e02c1c28e43b 100644
--- a/pkgs/by-name/in/invidious/package.nix
+++ b/pkgs/by-name/in/invidious/package.nix
@@ -155,6 +155,7 @@ crystal.buildCrystalPackage rec {
     maintainers = with lib.maintainers; [
       _999eagle
       GaetanLepage
+      Fijxu
     ];
     platforms = lib.platforms.linux;
   };
