From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] deepin-desktop-theme: set dontWrapQtApps
Date: Sat, 09 Aug 2025 06:53:43 +0000
Message-ID: <432198.patch.e7d497599882@nixpkgs.nixlore.dev>
In-Reply-To: <432198@nixpkgs.nixlore.dev>
References: <432198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432198/commits/e7d497599882f4cee568fe9b3bfc1fe1547e9501
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/artwork/deepin-desktop-theme/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/deepin/artwork/deepin-desktop-theme/default.nix b/pkgs/desktops/deepin/artwork/deepin-desktop-theme/default.nix
index b22202590b92..d52b7cb3b2f6 100644
--- a/pkgs/desktops/deepin/artwork/deepin-desktop-theme/default.nix
+++ b/pkgs/desktops/deepin/artwork/deepin-desktop-theme/default.nix
@@ -37,6 +37,9 @@ stdenv.mkDerivation rec {
     deepin-icon-theme
   ];
 
+  # breeze-icons propagates qtbase
+  dontWrapQtApps = true;
+
   dontDropIconThemeCache = true;
 
   preFixup = ''
