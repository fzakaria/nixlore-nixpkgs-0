From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.somajo: 2.4.3 -> 2.5.0
Date: Sat, 08 Aug 2026 21:53:16 +0000
Message-ID: <550616.patch.f2f539845c48@nixpkgs.nixlore.dev>
In-Reply-To: <550616@nixpkgs.nixlore.dev>
References: <550616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550616/commits/f2f539845c48ec1bcb1f081c3f88b1d7fa8ff20b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/somajo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/somajo/default.nix b/pkgs/development/python-modules/somajo/default.nix
index 3c79cf61a16a..5e81f308535a 100644
--- a/pkgs/development/python-modules/somajo/default.nix
+++ b/pkgs/development/python-modules/somajo/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "somajo";
-  version = "2.4.3";
+  version = "2.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tsproisl";
     repo = "SoMaJo";
     tag = "v${version}";
-    hash = "sha256-fq891LX6PukUEfrXplulhnisuPX/RqLAQ/5ty/Fvm9k=";
+    hash = "sha256-2ddFfwTZGAWBnZprkD5qTBezAOl9DaraNwwWWVGQz8I=";
   };
 
   build-system = [ setuptools ];
