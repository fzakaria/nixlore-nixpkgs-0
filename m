From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygls: 2.1.1 -> 3.0.0
Date: Fri, 04 Dec 2026 01:37:02 +0000
Message-ID: <597294.patch.52c44f4ee31f@nixpkgs.nixlore.dev>
In-Reply-To: <597294@nixpkgs.nixlore.dev>
References: <597294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597294/commits/52c44f4ee31fbdc300531ffe7c3eba35305cfd03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygls/default.nix b/pkgs/development/python-modules/pygls/default.nix
index 5e9a8386c8a0..5b45d4de2b36 100644
--- a/pkgs/development/python-modules/pygls/default.nix
+++ b/pkgs/development/python-modules/pygls/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pygls";
-  version = "2.1.1";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openlawlibrary";
     repo = "pygls";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jxc1nKxfiRenb629a2WCZOzqyIOvT5XU4NrjmKPlDHk=";
+    hash = "sha256-LfkCAlrj3/Lv4keVSmjeh+KoY2TDSDcWPYn5YHq0KAE=";
   };
 
   nativeBuildInputs = [
