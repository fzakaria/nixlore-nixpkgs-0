From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] dosis: fix homepage
Date: Fri, 25 Sep 2026 22:34:07 +0000
Message-ID: <566992.patch.76f0259ba929@nixpkgs.nixlore.dev>
In-Reply-To: <566992@nixpkgs.nixlore.dev>
References: <566992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566992/commits/76f0259ba9296cd9a949c8cfd6a11eb3f8f1d109
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dosis/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dosis/package.nix b/pkgs/by-name/do/dosis/package.nix
index da8a0e4a2076..2a0635a3e939 100644
--- a/pkgs/by-name/do/dosis/package.nix
+++ b/pkgs/by-name/do/dosis/package.nix
@@ -37,7 +37,7 @@ stdenvNoCC.mkDerivation rec {
       It comes in 7 incremental weights: ExtraLight, Light, Book, Medium,
       Semibold, Bold & ExtraBold
     '';
-    homepage = "http://www.impallari.com/dosis";
+    homepage = "https://github.com/impallari/Dosis";
     license = lib.licenses.ofl;
     maintainers = [ ];
     platforms = lib.platforms.all;
