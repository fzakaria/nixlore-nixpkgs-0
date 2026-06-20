From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meld: 3.23.1 -> 3.24.0
Date: Sat, 20 Jun 2026 11:05:18 +0000
Message-ID: <533583.patch.f9e4de7bd867@nixpkgs.nixlore.dev>
In-Reply-To: <533583@nixpkgs.nixlore.dev>
References: <533583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533583/commits/f9e4de7bd867a2585cbd6f4dad2bc970fafaca2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meld/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/meld/package.nix b/pkgs/by-name/me/meld/package.nix
index 546926def185..3d7bc880e1f5 100644
--- a/pkgs/by-name/me/meld/package.nix
+++ b/pkgs/by-name/me/meld/package.nix
@@ -22,13 +22,13 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "meld";
-  version = "3.23.1";
+  version = "3.24.0";
 
   pyproject = false;
 
   src = fetchurl {
     url = "mirror://gnome/sources/meld/${lib.versions.majorMinor finalAttrs.version}/meld-${finalAttrs.version}.tar.xz";
-    hash = "sha256-c/gnkkZjx8a0UadMg4UwTZn+qhPIH04KFx2ll8aENXQ=";
+    hash = "sha256-GfA2KX58iVFFFrzS5WGC2yuyuhO0hQiTwc5ZdEUBi5Q=";
   };
 
   nativeBuildInputs = [
