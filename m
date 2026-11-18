From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zensical: 0.1.1 -> 0.1.2
Date: Wed, 18 Nov 2026 07:34:50 +0000
Message-ID: <589796.patch.23d8413604dd@nixpkgs.nixlore.dev>
In-Reply-To: <589796@nixpkgs.nixlore.dev>
References: <589796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589796/commits/23d8413604dd2f2c226210aabf853bd462e866a3
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zensical/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/zensical/default.nix b/pkgs/development/python-modules/zensical/default.nix
index 35a5969b8c51..cc875a078f85 100644
--- a/pkgs/development/python-modules/zensical/default.nix
+++ b/pkgs/development/python-modules/zensical/default.nix
@@ -24,19 +24,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zensical";
-  version = "0.1.1";
+  version = "0.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zensical";
     repo = "zensical";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ssdnmg1bvRxcNfjKCleKDA4XOuOru1nLuVVX+B5qMls=";
+    hash = "sha256-UH9iuQUCUB6Y1N/p2/c+71PftgWgd/nJNypLkaxnhsg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-bse528U80zjZSXcGNpzJtJGlujCFhpPiBTcJ/vzoneg=";
+    hash = "sha256-/cAzZFcv9pp3fC9vUZVqK2TMuCwzFWX1QxdqtTo3Yo8=";
   };
 
   nativeBuildInputs = with rustPlatform; [
