From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-ndn: 0.5.0 -> 0.5.2
Date: Sat, 24 Oct 2026 13:09:19 +0000
Message-ID: <578319.patch.c0ce19a9f9f4@nixpkgs.nixlore.dev>
In-Reply-To: <578319@nixpkgs.nixlore.dev>
References: <578319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578319/commits/c0ce19a9f9f426e6d20c0d0e0ecc54a59c44a278
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-ndn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-ndn/default.nix b/pkgs/development/python-modules/python-ndn/default.nix
index df695bb88631..f5f97706296b 100644
--- a/pkgs/development/python-modules/python-ndn/default.nix
+++ b/pkgs/development/python-modules/python-ndn/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "python-ndn";
-  version = "0.5.0";
+  version = "0.5.2";
 
   pyproject = true;
 
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "named-data";
     repo = "python-ndn";
     tag = "v${version}";
-    hash = "sha256-8fcBIcZ2l6mkKe9YQe5+5fh7+vK9qxzBO2kLRUONumQ=";
+    hash = "sha256-STn1QnU1spxsACXjWGkGa18Rnqc7yC4NIgWkECA0wnA=";
   };
 
   nativeBuildInputs = [
