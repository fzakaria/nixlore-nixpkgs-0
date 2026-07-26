From: "rszyma" <rszyma.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmms: add wayland support
Date: Sun, 26 Jul 2026 14:13:16 +0000
Message-ID: <545963.patch.2b35b3307229@nixpkgs.nixlore.dev>
In-Reply-To: <545963@nixpkgs.nixlore.dev>
References: <545963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545963/commits/2b35b3307229f4ad84c56a22edd317b228006b23
X-GitHub-Login: rszyma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmms/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lm/lmms/package.nix b/pkgs/by-name/lm/lmms/package.nix
index 3d9150708c24..e06dd8124469 100644
--- a/pkgs/by-name/lm/lmms/package.nix
+++ b/pkgs/by-name/lm/lmms/package.nix
@@ -81,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     fftwFloat
     qt5.qtbase
     qt5.qtsvg
+    qt5.qtwayland
     qt5.qtx11extras
     libsamplerate
     libsndfile
