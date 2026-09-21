From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lufus: move icon to spec-compliant location
Date: Mon, 21 Sep 2026 21:02:28 +0000
Message-ID: <565651.patch.7daab2f2eb05@nixpkgs.nixlore.dev>
In-Reply-To: <565651@nixpkgs.nixlore.dev>
References: <565651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565651/commits/7daab2f2eb05227521016149514ad172d0669b77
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
