From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] todoist-electron: comply with freedesktop icon specification
Date: Tue, 17 Feb 2026 11:15:52 +0000
Message-ID: <491354.patch.529ad5d61b11@nixpkgs.nixlore.dev>
In-Reply-To: <491354@nixpkgs.nixlore.dev>
References: <491354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491354/commits/529ad5d61b11d01972a30dd2c8d085631a240da8
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/todoist-electron/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/todoist-electron/package.nix b/pkgs/by-name/to/todoist-electron/package.nix
index 9edcaebe2efe..f0fd3a508b8a 100644
--- a/pkgs/by-name/to/todoist-electron/package.nix
+++ b/pkgs/by-name/to/todoist-electron/package.nix
@@ -37,7 +37,7 @@ appimageTools.wrapAppImage {
   # Add desktop convencience stuff
   extraInstallCommands = ''
     install -D --mode 0644 ${appimageContents}/todoist.desktop -t $out/share/applications
-    install -D --mode 0644 ${appimageContents}/todoist.png -t $out/share/pixmaps
+    install -D --mode 0644 ${appimageContents}/todoist.png -t $out/share/icons/hicolor/512x512/apps
     substituteInPlace $out/share/applications/todoist.desktop \
       --replace-fail "Exec=AppRun" "Exec=todoist-electron --" \
       --replace-fail "Exec=todoist" "Exec=todoist-electron --"
