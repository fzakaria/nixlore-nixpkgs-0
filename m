From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quarkus: 3.40.1 -> 3.40.1.1
Date: Mon, 19 Oct 2026 19:24:42 +0000
Message-ID: <576080.patch.e2e9a3f9a21a@nixpkgs.nixlore.dev>
In-Reply-To: <576080@nixpkgs.nixlore.dev>
References: <576080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576080/commits/e2e9a3f9a21a67a2ceea8e36c29155b7562057f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quarkus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quarkus/package.nix b/pkgs/by-name/qu/quarkus/package.nix
index 5bfcf7c92ca4..0ba808ef8856 100644
--- a/pkgs/by-name/qu/quarkus/package.nix
+++ b/pkgs/by-name/qu/quarkus/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quarkus-cli";
-  version = "3.40.1";
+  version = "3.40.1.1";
 
   src = fetchurl {
     url = "https://github.com/quarkusio/quarkus/releases/download/${finalAttrs.version}/quarkus-cli-${finalAttrs.version}.tar.gz";
-    hash = "sha256-xLYufIcJ2W5Zqp3EoXapGBPSpVpDlQ0W0vyKMcNVzJo=";
+    hash = "sha256-g1XFXOEWzaBi5v9WqAEP7u98BMcPCr16zdLoaEjccYQ=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
