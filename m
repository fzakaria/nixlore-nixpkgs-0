From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.orgparse: 0.4.20250520 -> 0.4.20251020
Date: Wed, 05 Nov 2025 08:06:07 +0000
Message-ID: <458756.patch.982cede53b6b@nixpkgs.nixlore.dev>
In-Reply-To: <458756@nixpkgs.nixlore.dev>
References: <458756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458756/commits/982cede53b6b01b88972085e79f5b7e60e0a3e13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/orgparse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/orgparse/default.nix b/pkgs/development/python-modules/orgparse/default.nix
index 2ee36ebbb55b..cfa8a419666c 100644
--- a/pkgs/development/python-modules/orgparse/default.nix
+++ b/pkgs/development/python-modules/orgparse/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "orgparse";
-  version = "0.4.20250520";
+  version = "0.4.20251020";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "karlicoss";
     repo = "orgparse";
     tag = "v${version}";
-    hash = "sha256-y3mkGCZvikbmymgvPOWq4GLxoFmslXGm/cxR2PZ6DRM=";
+    hash = "sha256-RJ+1HVI9OgbylBxdEztpQ4v0MG0PUFqXlFfe0vsDaTg=";
   };
 
   build-system = [
