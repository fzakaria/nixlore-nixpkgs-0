From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flash-attn: set pname to flash-attn to fix build
Date: Tue, 08 Sep 2026 08:48:26 +0000
Message-ID: <561201.patch.3562916253c5@nixpkgs.nixlore.dev>
In-Reply-To: <561201@nixpkgs.nixlore.dev>
References: <561201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561201/commits/3562916253c5e5259c923d3fe8caf8dc2914e226
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flash-attn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/flash-attn/default.nix b/pkgs/development/python-modules/flash-attn/default.nix
index 5ca662baca03..60ff02175341 100644
--- a/pkgs/development/python-modules/flash-attn/default.nix
+++ b/pkgs/development/python-modules/flash-attn/default.nix
@@ -26,7 +26,7 @@ let
   inherit (cudaPackages.flags) dropDots;
 in
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
-  pname = "flash-attention";
+  pname = "flash-attn";
   version = "2.8.3.post1";
   pyproject = true;
   __structuredAttrs = true;
