From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] libre-bodoni: update homepage
Date: Mon, 22 Jun 2026 22:29:16 +0000
Message-ID: <534408.patch.947cfbb0adc7@nixpkgs.nixlore.dev>
In-Reply-To: <534408@nixpkgs.nixlore.dev>
References: <534408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534408/commits/947cfbb0adc7b1e88f2e4791da4cbf35ab0b11d9
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libre-bodoni/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libre-bodoni/package.nix b/pkgs/by-name/li/libre-bodoni/package.nix
index 7944104b5643..0122d8257a58 100644
--- a/pkgs/by-name/li/libre-bodoni/package.nix
+++ b/pkgs/by-name/li/libre-bodoni/package.nix
@@ -65,7 +65,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       Libre Bodoni currently features four styles: Regular, Italic, Bold and
       Bold Italic.
     '';
-    homepage = "https://github.com/impallari/Libre-Bodoni";
+    homepage = "https://github.com/googlefonts/Libre-Bodoni";
     license = lib.licenses.ofl;
     maintainers = with lib.maintainers; [ pancaek ];
     platforms = lib.platforms.all;
