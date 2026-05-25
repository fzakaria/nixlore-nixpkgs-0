From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lufus: move icon to spec-compliant location
Date: Mon, 25 May 2026 19:41:01 +0000
Message-ID: <524163.patch.1c9079908310@nixpkgs.nixlore.dev>
In-Reply-To: <524163@nixpkgs.nixlore.dev>
References: <524163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524163/commits/1c90799083105a82ce1b1714e353c5489868ce90
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lufus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/lufus/package.nix b/pkgs/by-name/lu/lufus/package.nix
index 49bc9654bf62..5bb509796517 100644
--- a/pkgs/by-name/lu/lufus/package.nix
+++ b/pkgs/by-name/lu/lufus/package.nix
@@ -44,7 +44,7 @@ python313Packages.buildPythonApplication (finalAttrs: {
       --add-flags "-m lufus" \
       --prefix PYTHONPATH : "$out/${python313Packages.python.sitePackages}:${python313Packages.makePythonPath finalAttrs.propagatedBuildInputs}"
 
-    install -Dm644 src/lufus/gui/assets/lufus.png $out/share/pixmaps/lufus.png
+    install -Dm644 src/lufus/gui/assets/lufus.png -t $out/share/icons/hicolor/64x64/apps
 
     copyDesktopItems
   '';
