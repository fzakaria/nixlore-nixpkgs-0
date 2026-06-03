From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dynarmic: 6.7.0-unstable-2026-05-19 -> 0-unstable-2026-09-26
Date: Wed, 03 Jun 2026 00:15:43 +0000
Message-ID: <527346.patch.67efa4391dda@nixpkgs.nixlore.dev>
In-Reply-To: <527346@nixpkgs.nixlore.dev>
References: <527346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527346/commits/67efa4391dda4ec99f5dc98d4cf966684ee7fed5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dy/dynarmic/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/dy/dynarmic/package.nix b/pkgs/by-name/dy/dynarmic/package.nix
index 408e0844bef1..47aded093e79 100644
--- a/pkgs/by-name/dy/dynarmic/package.nix
+++ b/pkgs/by-name/dy/dynarmic/package.nix
@@ -18,18 +18,16 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "dynarmic";
-  version = "6.7.0-unstable-2026-05-19";
+  version = "0-unstable-2026-09-26";
 
   src = fetchFromGitHub {
     owner = "azahar-emu";
     repo = "dynarmic";
-    rev = "c5f5b0d7fca772b7d2d4d8ba0975ce8653f4b055";
-    hash = "sha256-ecEVqQHP2pwyqAl1s1HKBxaqSLmfOdcQP2rKbla+RLM=";
+    rev = "a46601580d5512d324104f985b5f0209dc980ddc";
+    hash = "sha256-UbzPwYVt5rafA4ceHcYsQbBqX4HgGfPK1T4WWb10XBQ=";
   };
 
   patches = [
-    # https://github.com/azahar-emu/dynarmic/pull/3
-    ./0001-xbyak-Fix-tests-when-using-newer-versions.patch
   ];
 
   strictDeps = true;
