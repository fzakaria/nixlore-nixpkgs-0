From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygsl: 2.6.4 -> 2.6.5
Date: Sun, 26 Jul 2026 19:49:47 +0000
Message-ID: <546048.patch.8b1363df3a8b@nixpkgs.nixlore.dev>
In-Reply-To: <546048@nixpkgs.nixlore.dev>
References: <546048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546048/commits/8b1363df3a8bf4ba7c0b9baf184994add1a9ac22
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygsl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygsl/default.nix b/pkgs/development/python-modules/pygsl/default.nix
index 6db2fe61a5d7..77658e68af7f 100644
--- a/pkgs/development/python-modules/pygsl/default.nix
+++ b/pkgs/development/python-modules/pygsl/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pygsl";
-  version = "2.6.4";
+  version = "2.6.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pygsl";
     repo = "pygsl";
     tag = "v${version}";
-    hash = "sha256-dZIWOwRRrF1bux9UTIxN31/S380wPT4gpQ/gYbUO4FQ=";
+    hash = "sha256-o1bJUebv9nP7oMI/UscLe7Bya82wwl3NPr8WerZ1K9I=";
   };
 
   nativeBuildInputs = [
