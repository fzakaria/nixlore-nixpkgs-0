From: "Frozen Moon" <120668955+FrozenOverTheMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] Update package.nix Fixed case sensitivity with libx11
Date: Fri, 24 Jul 2026 21:07:59 +0000
Message-ID: <545388.patch.f029c16039b6@nixpkgs.nixlore.dev>
In-Reply-To: <545388@nixpkgs.nixlore.dev>
References: <545388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545388/commits/f029c16039b6a698f0891880ae562dcda7afe099
X-GitHub-Login: FrozenOverTheMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chronicler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chronicler/package.nix b/pkgs/by-name/ch/chronicler/package.nix
index 4af93a77e012..614f8148f61b 100644
--- a/pkgs/by-name/ch/chronicler/package.nix
+++ b/pkgs/by-name/ch/chronicler/package.nix
@@ -16,7 +16,7 @@
 , gdk-pixbuf
 , atk
 , libappindicator-gtk3
-, libX11
+, libx11
 , libXcomposite
 , libXdamage
 , libXext
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     atk
     at-spi2-atk
     libappindicator-gtk3
-    libX11
+    libx11
     libXcomposite
     libXdamage
     libXext
