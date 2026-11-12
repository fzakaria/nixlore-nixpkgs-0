From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.optax: 0.2.8 -> 0.2.9
Date: Thu, 12 Nov 2026 09:55:31 +0000
Message-ID: <587098.patch.68f75ebc7365@nixpkgs.nixlore.dev>
In-Reply-To: <587098@nixpkgs.nixlore.dev>
References: <587098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587098/commits/68f75ebc7365529408071b6dcdadd2a5ac092191
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-deepmind/optax/compare/v0.2.8...v0.2.9

Changelog: https://github.com/google-deepmind/optax/releases/tag/v0.2.9
---
 pkgs/development/python-modules/optax/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/optax/default.nix b/pkgs/development/python-modules/optax/default.nix
index dc678e2e8ae5..eddc47a33b95 100644
--- a/pkgs/development/python-modules/optax/default.nix
+++ b/pkgs/development/python-modules/optax/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "optax";
-  version = "0.2.8";
+  version = "0.2.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google-deepmind";
     repo = "optax";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dVmMacQx6V5lv0z4nWUTlekuEDqtIZlxJazAeA9UR+E=";
+    hash = "sha256-K/N46I6TA6uiRtQqN4L5k9bas4ZgbcjWibNiHRrKHjE=";
   };
 
   outputs = [
