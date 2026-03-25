From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchprofile: 0.0.4 -> 0.1.0
Date: Wed, 25 Mar 2026 16:23:39 +0000
Message-ID: <503422.patch.f2b817bd3179@nixpkgs.nixlore.dev>
In-Reply-To: <503422@nixpkgs.nixlore.dev>
References: <503422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503422/commits/f2b817bd31790fd31efd43e7bcd650f100807cb4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchprofile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torchprofile/default.nix b/pkgs/development/python-modules/torchprofile/default.nix
index 976b14605a9f..2d59750525e1 100644
--- a/pkgs/development/python-modules/torchprofile/default.nix
+++ b/pkgs/development/python-modules/torchprofile/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "torchprofile";
-  version = "0.0.4";
+  version = "0.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zhijian-liu";
     repo = "torchprofile";
     tag = "v${version}";
-    hash = "sha256-ynRrGHzroyv8T8fggJAag7u6XBOx+uN49HSIe46Bcek=";
+    hash = "sha256-t8ICoA6jiU3u9TywMjZeFZdMnbWEel4LoPWhun0kHI0=";
   };
 
   build-system = [
