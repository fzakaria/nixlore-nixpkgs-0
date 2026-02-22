From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dynarmic: 6.7.0-unstable-2026-01-04 -> 6.7.0-unstable-2026-05-19
Date: Sun, 22 Feb 2026 05:36:48 +0000
Message-ID: <492944.patch.1457d748d7bc@nixpkgs.nixlore.dev>
In-Reply-To: <492944@nixpkgs.nixlore.dev>
References: <492944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492944/commits/1457d748d7bc06c87b26b8790944bf0f2192d312
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/dy/dynarmic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dy/dynarmic/package.nix b/pkgs/by-name/dy/dynarmic/package.nix
index 5e927b4ae056..408e0844bef1 100644
--- a/pkgs/by-name/dy/dynarmic/package.nix
+++ b/pkgs/by-name/dy/dynarmic/package.nix
@@ -18,13 +18,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "dynarmic";
-  version = "6.7.0-unstable-2026-01-04";
+  version = "6.7.0-unstable-2026-05-19";
 
   src = fetchFromGitHub {
     owner = "azahar-emu";
     repo = "dynarmic";
-    rev = "526227eebe1efff3fb14dbf494b9c5b44c2e9c1f";
-    hash = "sha256-WG9mUFUnhEEF0+qsQzslTAj1nox3jaz6rVKs245EtV4=";
+    rev = "c5f5b0d7fca772b7d2d4d8ba0975ce8653f4b055";
+    hash = "sha256-ecEVqQHP2pwyqAl1s1HKBxaqSLmfOdcQP2rKbla+RLM=";
   };
 
   patches = [
