From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kupfer: 328 -> 329
Date: Tue, 02 Dec 2025 06:23:22 +0000
Message-ID: <467034.patch.4079caf3503c@nixpkgs.nixlore.dev>
In-Reply-To: <467034@nixpkgs.nixlore.dev>
References: <467034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467034/commits/4079caf3503cd4b79cab4fe3e6a5c1745abab1ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kupfer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/kupfer/package.nix b/pkgs/by-name/ku/kupfer/package.nix
index 9de95c5fa487..421b98a8f921 100644
--- a/pkgs/by-name/ku/kupfer/package.nix
+++ b/pkgs/by-name/ku/kupfer/package.nix
@@ -20,13 +20,13 @@ with python3Packages;
 
 buildPythonApplication rec {
   pname = "kupfer";
-  version = "328";
+  version = "329";
 
   format = "other";
 
   src = fetchurl {
     url = "https://github.com/kupferlauncher/kupfer/releases/download/v${version}/kupfer-v${version}.tar.xz";
-    sha256 = "sha256-1oPvcho54uXCvov4eTZTjObL0EecimfxVOxl+bOU6do=";
+    sha256 = "sha256-9kX30EYYkb7s/T5VfpyqZQ5F1wpvtWfTT790LZmVqq0=";
   };
 
   nativeBuildInputs = [
