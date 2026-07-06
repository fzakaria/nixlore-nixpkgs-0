From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vttlib: 0.12.0 -> 0.12.1
Date: Mon, 06 Jul 2026 07:33:41 +0000
Message-ID: <538897.patch.9366c9e42386@nixpkgs.nixlore.dev>
In-Reply-To: <538897@nixpkgs.nixlore.dev>
References: <538897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538897/commits/9366c9e42386119d7c5435dfc9579a0b2dbf8786
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vttlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vttlib/default.nix b/pkgs/development/python-modules/vttlib/default.nix
index d90b9c3c3bfd..8ff7b95a1555 100644
--- a/pkgs/development/python-modules/vttlib/default.nix
+++ b/pkgs/development/python-modules/vttlib/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "vttlib";
-  version = "0.12.0";
+  version = "0.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "daltonmaag";
     repo = "vttLib";
     rev = "v${version}";
-    hash = "sha256-ChsuzeFRQFDYGlAE4TWzE+et7yGLOfha1VqGcOdayOs=";
+    hash = "sha256-m6oxJj6JEKo3HUMfKNIqHwOHNpuCkA0R8ZrY5HLsiKc=";
   };
 
   build-system = [
