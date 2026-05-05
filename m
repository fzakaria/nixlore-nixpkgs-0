From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmplay2-qt6: add rubberband build input
Date: Tue, 05 May 2026 00:32:46 +0000
Message-ID: <516690.patch.c51299c5132a@nixpkgs.nixlore.dev>
In-Reply-To: <516690@nixpkgs.nixlore.dev>
References: <516690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516690/commits/c51299c5132a5143017ce0f09d423bd053dee060
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmplay2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/qm/qmplay2/package.nix b/pkgs/by-name/qm/qmplay2/package.nix
index 1799ab01f934..1da91154fb60 100644
--- a/pkgs/by-name/qm/qmplay2/package.nix
+++ b/pkgs/by-name/qm/qmplay2/package.nix
@@ -23,6 +23,7 @@
   taglib,
   vulkan-headers,
   vulkan-tools,
+  rubberband,
   # Configurable options
   qtVersion ? "6", # Can be 5 or 6
 }:
@@ -75,6 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     vulkan-tools
   ]
   ++ lib.optionals (qtVersion == "6") [
+    rubberband
     qt6.qt5compat
     qt6.qtbase
     qt6.qtsvg
