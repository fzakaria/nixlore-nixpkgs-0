From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymdown-extensions: 10.17.2 -> 10.21.1
Date: Tue, 09 Dec 2025 08:10:53 +0000
Message-ID: <469227.patch.96a133c11e34@nixpkgs.nixlore.dev>
In-Reply-To: <469227@nixpkgs.nixlore.dev>
References: <469227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469227/commits/96a133c11e344fd9120141e479deeb6ca9bf6303
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pymdown-extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymdown-extensions/default.nix b/pkgs/development/python-modules/pymdown-extensions/default.nix
index 628a9a3bf8d4..63e673165224 100644
--- a/pkgs/development/python-modules/pymdown-extensions/default.nix
+++ b/pkgs/development/python-modules/pymdown-extensions/default.nix
@@ -45,14 +45,14 @@ let
 in
 buildPythonPackage rec {
   pname = "pymdown-extensions";
-  version = "10.17.2";
+  version = "10.21.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "facelessuser";
     repo = "pymdown-extensions";
     tag = version;
-    hash = "sha256-eE7DgMdUqSzjeDU7hZ7FCZC8Oyj2YpPtjAQbaLPKOhk=";
+    hash = "sha256-ZgiDiYEIPXiHxN+3qHLFIjRftQwGAoPOv7RCWPBgxNM=";
   };
 
   build-system = [ hatchling ];
