From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quarkus: 3.38.2 -> 3.39.5
Date: Fri, 04 Sep 2026 22:25:36 +0000
Message-ID: <560024.patch.b61ab2bcd683@nixpkgs.nixlore.dev>
In-Reply-To: <560024@nixpkgs.nixlore.dev>
References: <560024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560024/commits/b61ab2bcd683dedd43292d4c76bdacf675e648bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quarkus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quarkus/package.nix b/pkgs/by-name/qu/quarkus/package.nix
index 93d3e34938ef..9f525916197f 100644
--- a/pkgs/by-name/qu/quarkus/package.nix
+++ b/pkgs/by-name/qu/quarkus/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quarkus-cli";
-  version = "3.38.2";
+  version = "3.39.5";
 
   src = fetchurl {
     url = "https://github.com/quarkusio/quarkus/releases/download/${finalAttrs.version}/quarkus-cli-${finalAttrs.version}.tar.gz";
-    hash = "sha256-OmQlwKRnQXGYVS/ehhj/8Yt9IgaGaIVL9V+NgJG9+hg=";
+    hash = "sha256-jVokge3colai8SC5HrB9EFsq6Gv7IPQn4193fpdbLnk=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
