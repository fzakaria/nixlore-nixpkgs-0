From: "cowburrs" <cowburrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] feat(exo 2): I didn't remove karla T-T
Date: Fri, 09 Jan 2026 05:17:06 +0000
Message-ID: <478295.patch.3476b4367c57@nixpkgs.nixlore.dev>
In-Reply-To: <478295@nixpkgs.nixlore.dev>
References: <478295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478295/commits/3476b4367c57489bfa601febc1f13d9658fe81d5
X-GitHub-Login: cowburrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exo_2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/exo_2/package.nix b/pkgs/by-name/ex/exo_2/package.nix
index 641e8069d74d..65734e60448d 100644
--- a/pkgs/by-name/ex/exo_2/package.nix
+++ b/pkgs/by-name/ex/exo_2/package.nix
@@ -36,7 +36,7 @@ stdenvNoCC.mkDerivation {
 			that will perform much better at small text sizes and
 			in long texts.
     '';
-    homepage = "https://github.com/googlefonts/karla";
+    homepage = "https://github.com/googlefonts/Exo-2.0";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ cowburrs ];
