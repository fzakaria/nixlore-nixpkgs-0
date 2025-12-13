From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ssort: 0.15.0 -> 0.16.0
Date: Sat, 13 Dec 2025 04:31:10 +0000
Message-ID: <470349.patch.8d8f8c96581d@nixpkgs.nixlore.dev>
In-Reply-To: <470349@nixpkgs.nixlore.dev>
References: <470349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470349/commits/8d8f8c96581d793da6df17e21857f4f99c913f9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ssort/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ssort/default.nix b/pkgs/development/python-modules/ssort/default.nix
index 381471773977..0372acbd0075 100644
--- a/pkgs/development/python-modules/ssort/default.nix
+++ b/pkgs/development/python-modules/ssort/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "ssort";
-  version = "0.15.0";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bwhmather";
     repo = "ssort";
     tag = version;
-    hash = "sha256-7WeLhetqbqiQQlDmoWSMzydhiKcdI2CbemKjWJd5Uoc=";
+    hash = "sha256-QVodBJsYryVue0QXaZbjo1JtwuCBUiuZ+XU+I7jJCq8=";
   };
 
   build-system = [ setuptools ];
