From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imagecodecs: 2026.10.10 -> 2026.11.11
Date: Sun, 29 Nov 2026 00:27:05 +0000
Message-ID: <594811.patch.9ffd68ccef94@nixpkgs.nixlore.dev>
In-Reply-To: <594811@nixpkgs.nixlore.dev>
References: <594811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594811/commits/9ffd68ccef9460fce6f3ade12e7f1e982055c492
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imagecodecs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imagecodecs/default.nix b/pkgs/development/python-modules/imagecodecs/default.nix
index 92cbec2e673d..55a8687cbf3c 100644
--- a/pkgs/development/python-modules/imagecodecs/default.nix
+++ b/pkgs/development/python-modules/imagecodecs/default.nix
@@ -32,14 +32,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "imagecodecs";
-  version = "2026.10.10";
+  version = "2026.11.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cgohlke";
     repo = "imagecodecs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PGctU16wv0bisjJ8JwZxfUrIMzU9lR0A+pnvoBl2SY4=";
+    hash = "sha256-GvOVSbPANKHs7llLmWWUIKahnvw4Fy0LcMEwAu5HKk4=";
   };
 
   build-system = [
