From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kora-icon-theme: set dontWrapQtApps
Date: Sat, 09 Aug 2025 06:53:41 +0000
Message-ID: <432198.patch.70f5d13cb2d2@nixpkgs.nixlore.dev>
In-Reply-To: <432198@nixpkgs.nixlore.dev>
References: <432198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432198/commits/70f5d13cb2d28c897e9f06f5b8a0bb98c3b94b0a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kora-icon-theme/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ko/kora-icon-theme/package.nix b/pkgs/by-name/ko/kora-icon-theme/package.nix
index 5996ec27e1e1..61f11515f6f8 100644
--- a/pkgs/by-name/ko/kora-icon-theme/package.nix
+++ b/pkgs/by-name/ko/kora-icon-theme/package.nix
@@ -30,6 +30,9 @@ stdenvNoCC.mkDerivation rec {
     hicolor-icon-theme
   ];
 
+  # breeze-icons propagates qtbase
+  dontWrapQtApps = true;
+
   dontDropIconThemeCache = true;
 
   installPhase = ''
