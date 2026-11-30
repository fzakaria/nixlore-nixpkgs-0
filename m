From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fx-sh: 0.0.16 -> 0.0.18
Date: Mon, 30 Nov 2026 03:51:15 +0000
Message-ID: <595356.patch.2d372fa9b781@nixpkgs.nixlore.dev>
In-Reply-To: <595356@nixpkgs.nixlore.dev>
References: <595356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595356/commits/2d372fa9b781a532225455e34be276151c0d8513
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fx/fx-sh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fx/fx-sh/package.nix b/pkgs/by-name/fx/fx-sh/package.nix
index 462b7bbca24f..10f10b44fc14 100644
--- a/pkgs/by-name/fx/fx-sh/package.nix
+++ b/pkgs/by-name/fx/fx-sh/package.nix
@@ -11,13 +11,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fx-sh";
-  version = "0.0.16";
+  version = "0.0.18";
 
   src = fetchFromGitHub {
     owner = "vercel-labs";
     repo = "fx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zAvoaadFqjLEsXQt9GyU0ziHaW6wMh2JRCR2PSB1AZU=";
+    hash = "sha256-4fO/tDl1BwP1ZMFx2s9GK/vBd74dGe8KDdN6B5/+A2E=";
   };
 
   strictDeps = true;
