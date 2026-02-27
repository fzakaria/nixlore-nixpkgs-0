From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flexoptix-app: move icon to spec-compliant location
Date: Fri, 27 Feb 2026 08:57:34 +0000
Message-ID: <494645.patch.b2aacf39f9d4@nixpkgs.nixlore.dev>
In-Reply-To: <494645@nixpkgs.nixlore.dev>
References: <494645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494645/commits/b2aacf39f9d4d389673fdceeb7f09be9b35129fd
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flexoptix-app/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flexoptix-app/package.nix b/pkgs/by-name/fl/flexoptix-app/package.nix
index d10bf8ef1db7..acdad03fef11 100644
--- a/pkgs/by-name/fl/flexoptix-app/package.nix
+++ b/pkgs/by-name/fl/flexoptix-app/package.nix
@@ -53,7 +53,7 @@ appimageTools.wrapAppImage {
   extraInstallCommands = ''
     # Add desktop convencience stuff
     install -Dm444 ${appimageContents}/flexoptix-app.desktop -t $out/share/applications
-    install -Dm444 ${appimageContents}/flexoptix-app.png -t $out/share/pixmaps
+    install -Dm444 ${appimageContents}/flexoptix-app.png -t $out/share/icons/
     substituteInPlace $out/share/applications/flexoptix-app.desktop \
       --replace-fail 'Exec=AppRun' "Exec=$out/bin/${pname} --"
 
