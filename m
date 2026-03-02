From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hterm: move icon to spec-compliant location
Date: Mon, 02 Mar 2026 20:44:58 +0000
Message-ID: <495953.patch.440f284c6c14@nixpkgs.nixlore.dev>
In-Reply-To: <495953@nixpkgs.nixlore.dev>
References: <495953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495953/commits/440f284c6c147db42bb3b00e071158c5ee25c195
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/hterm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ht/hterm/package.nix b/pkgs/by-name/ht/hterm/package.nix
index bbd8e1d918a2..38ca376ee5a5 100644
--- a/pkgs/by-name/ht/hterm/package.nix
+++ b/pkgs/by-name/ht/hterm/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
     install -m755 -D hterm $out/bin/hterm
-    install -m644 -D desktop/hterm.png $out/share/pixmaps/hterm.png
+    install -m644 -D desktop/hterm.png -t $out/share/icons/hicolor/32x32/apps
     install -m644 -D desktop/hterm.desktop $out/share/applications/hterm.desktop
     runHook postInstall
   '';
