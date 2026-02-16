From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatmcp: move icon to spec-compliant location
Date: Mon, 16 Feb 2026 23:28:04 +0000
Message-ID: <491205.patch.7431cb33edc5@nixpkgs.nixlore.dev>
In-Reply-To: <491205@nixpkgs.nixlore.dev>
References: <491205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491205/commits/7431cb33edc5b74adf97bb81cddb6ba9d1bf69a5
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatmcp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chatmcp/package.nix b/pkgs/by-name/ch/chatmcp/package.nix
index 31c4db7ccf7e..4fa6fcaa8305 100644
--- a/pkgs/by-name/ch/chatmcp/package.nix
+++ b/pkgs/by-name/ch/chatmcp/package.nix
@@ -40,7 +40,7 @@ flutter332.buildFlutterApplication rec {
   ];
 
   postInstall = ''
-    install -Dm0644 assets/logo.png $out/share/pixmaps/chatmcp.png
+    install -Dm0644 assets/logo.png $out/share/icons/hicolor/1024x1024/apps/chatmcp.png
   '';
 
   passthru = {
