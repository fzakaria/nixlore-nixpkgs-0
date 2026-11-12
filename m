From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etherpad-lite: use pnpm fetcherVersion 5
Date: Thu, 12 Nov 2026 11:52:44 +0000
Message-ID: <587154.patch.e6322ab98a1d@nixpkgs.nixlore.dev>
In-Reply-To: <587154@nixpkgs.nixlore.dev>
References: <587154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587154/commits/e6322ab98a1ded4df97b6ececbbaf914399a6cca
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etherpad-lite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/et/etherpad-lite/package.nix b/pkgs/by-name/et/etherpad-lite/package.nix
index 2c00f2652b16..36bbf17d0be2 100644
--- a/pkgs/by-name/et/etherpad-lite/package.nix
+++ b/pkgs/by-name/et/etherpad-lite/package.nix
@@ -31,8 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_12;
-    fetcherVersion = 4;
-    hash = "sha256-x9zPZh0Aa/RQDq/fmmzIfQ9sbMR9Gc8YeazwunMp9GU=";
+    fetcherVersion = 5;
+    hash = "sha256-KL91GyFTn2pDwiQcDOHLrdNi9XKF91+NiNCCvoqloN8=";
   };
 
   nativeBuildInputs = [
