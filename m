From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubase: 0-unstable-2024-03-07 -> 0-unstable-2025-12-30
Date: Thu, 02 Apr 2026 00:37:01 +0000
Message-ID: <505865.patch.e31135aec5b1@nixpkgs.nixlore.dev>
In-Reply-To: <505865@nixpkgs.nixlore.dev>
References: <505865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505865/commits/e31135aec5b1d88a35a01ee50a4d1c5cae612fb9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ub/ubase/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ub/ubase/package.nix b/pkgs/by-name/ub/ubase/package.nix
index d6d1e7d58591..3ee4c1d688e1 100644
--- a/pkgs/by-name/ub/ubase/package.nix
+++ b/pkgs/by-name/ub/ubase/package.nix
@@ -10,12 +10,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ubase";
-  version = "0-unstable-2024-03-07";
+  version = "0-unstable-2025-12-30";
 
   src = fetchgit {
     url = "https://git.suckless.org/ubase";
-    rev = "a570a80ed1606bed43118cb148fc83c3ac22b5c1";
-    hash = "sha256-afsTkctATIZ6ug9S2gIGoxtFM1h/esgsexyuxXpocs0=";
+    rev = "e8249b49ca3e02032dece5e0cdac3d236667a6d9";
+    hash = "sha256-/XwDmhIBjISUyS1hBMcfBe5i4ISKj6sJTGb4lYfJqO0=";
   };
 
   strictDeps = true;
