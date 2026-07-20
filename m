From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] displaycal: 3.9.18 -> 3.9.19
Date: Mon, 20 Jul 2026 02:35:55 +0000
Message-ID: <543677.patch.82f355b454f9@nixpkgs.nixlore.dev>
In-Reply-To: <543677@nixpkgs.nixlore.dev>
References: <543677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543677/commits/82f355b454f9669bf9899e44c75743cd4a09b940
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/displaycal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/displaycal/package.nix b/pkgs/by-name/di/displaycal/package.nix
index c6cc6cfec6e9..8375cc8170a9 100644
--- a/pkgs/by-name/di/displaycal/package.nix
+++ b/pkgs/by-name/di/displaycal/package.nix
@@ -15,13 +15,13 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "displaycal";
-  version = "3.9.18";
+  version = "3.9.19";
   pyproject = true;
 
   src = fetchPypi {
     pname = "displaycal";
     inherit (finalAttrs) version;
-    hash = "sha256-mHUtO3vVIREzcIv6IFmPlo4nwuPPGDd9+UbIoXfvLYo=";
+    hash = "sha256-GHx+2VwuxwdMQh6fxY6V/EQJE4CPxer39Aj/QlMWbrw=";
   };
 
   nativeBuildInputs = [
