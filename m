From: =?utf-8?q?Manuel_V=C3=B6gele?= <develop@manuel-voegele.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eden: add dependency for theming support
Date: Sat, 28 Feb 2026 17:54:23 +0000
Message-ID: <495267.patch.8dc1acd567e2@nixpkgs.nixlore.dev>
In-Reply-To: <495267@nixpkgs.nixlore.dev>
References: <495267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495267/commits/8dc1acd567e20c7e0f119547a594f7215b6f1fe1
X-GitHub-Login: manuelVo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eden/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ed/eden/package.nix b/pkgs/by-name/ed/eden/package.nix
index 03a9d3ed524e..4c979eb84c70 100644
--- a/pkgs/by-name/ed/eden/package.nix
+++ b/pkgs/by-name/ed/eden/package.nix
@@ -104,6 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
     glslang
+    kdePackages.plasma-integration # Enables theming support in eden
     pkg-config
     python3
     qt6.qttools
