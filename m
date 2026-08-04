From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-fontconfig: 0.6.2 -> 0.6.3
Date: Tue, 04 Aug 2026 14:19:05 +0000
Message-ID: <549159.patch.c93b1d67f5fa@nixpkgs.nixlore.dev>
In-Reply-To: <549159@nixpkgs.nixlore.dev>
References: <549159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549159/commits/c93b1d67f5fa7b4a2ede2a14d8a8d08da4cf6fd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-fontconfig/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-fontconfig/default.nix b/pkgs/development/python-modules/python-fontconfig/default.nix
index bbe579e63648..b914a1890244 100644
--- a/pkgs/development/python-modules/python-fontconfig/default.nix
+++ b/pkgs/development/python-modules/python-fontconfig/default.nix
@@ -22,14 +22,14 @@ let
 in
 buildPythonPackage rec {
   pname = "python-fontconfig";
-  version = "0.6.2";
+  version = "0.6.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lilydjwg";
     repo = "python-fontconfig";
     tag = "v${version}";
-    hash = "sha256-4qxl5a9oKmhrF8O2OjA8X1wsHyEHL4ViRt20IcU/ANw=";
+    hash = "sha256-Z7Yj3TmUXBe1rJIuoo6TNB+3IaPfUFlFL+9Vo9fJU4c=";
   };
 
   build-system = [
