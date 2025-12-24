From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] kitsas: reorder inputs
Date: Wed, 24 Dec 2025 12:08:26 +0000
Message-ID: <473836.patch.1477fb725343@nixpkgs.nixlore.dev>
In-Reply-To: <473836@nixpkgs.nixlore.dev>
References: <473836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473836/commits/1477fb725343db5d67316abfda90eae9218b3ad5
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitsas/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kitsas/package.nix b/pkgs/by-name/ki/kitsas/package.nix
index be9988d60a45..8642e41db09c 100644
--- a/pkgs/by-name/ki/kitsas/package.nix
+++ b/pkgs/by-name/ki/kitsas/package.nix
@@ -2,10 +2,10 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  qt6,
-  poppler,
   libzip,
   pkg-config,
+  poppler,
+  qt6,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
