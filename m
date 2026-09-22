From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hatch-sphinx: 0.0.4 -> 0.0.5
Date: Tue, 22 Sep 2026 04:06:55 +0000
Message-ID: <565715.patch.94975c0723c2@nixpkgs.nixlore.dev>
In-Reply-To: <565715@nixpkgs.nixlore.dev>
References: <565715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565715/commits/94975c0723c2d50fb7059f486839c94a6b08655c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hatch-sphinx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hatch-sphinx/default.nix b/pkgs/development/python-modules/hatch-sphinx/default.nix
index a9454511dd6a..f663b2fa0221 100644
--- a/pkgs/development/python-modules/hatch-sphinx/default.nix
+++ b/pkgs/development/python-modules/hatch-sphinx/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "hatch-sphinx";
-  version = "0.0.4";
+  version = "0.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "llimeht";
     repo = "hatch-sphinx";
     tag = "v${version}";
-    hash = "sha256-8g0UkDMf05CVd2VbnV30pZpQ9chJhCkKfci7zmcIOoQ=";
+    hash = "sha256-8yImNwcuLFXQtXFCe6BMH4P6SH8GVS/U44vqN/XUjRU=";
   };
 
   build-system = [
