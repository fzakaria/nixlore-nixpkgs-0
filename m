From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-six: 1.17.0.20250515 -> 1.17.0.20251009
Date: Mon, 13 Oct 2025 16:41:50 +0000
Message-ID: <451723.patch.d7591b69d7aa@nixpkgs.nixlore.dev>
In-Reply-To: <451723@nixpkgs.nixlore.dev>
References: <451723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451723/commits/d7591b69d7aacd2369d8b00a05d1b7e758f00825
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-six/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-six/default.nix b/pkgs/development/python-modules/types-six/default.nix
index 73d44b31cfb5..9b8d99cfa181 100644
--- a/pkgs/development/python-modules/types-six/default.nix
+++ b/pkgs/development/python-modules/types-six/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "types-six";
-  version = "1.17.0.20250515";
+  version = "1.17.0.20251009";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_six";
     inherit version;
-    hash = "sha256-9PfwOYy3kwTog5czbmQrFelvvqz1uW12Jdo2awadLRg=";
+    hash = "sha256-7+AwZOzQ/7D3r+EzmQojmNhJPY0cHMEP89/kdtV7pE8=";
   };
 
   build-system = [ setuptools ];
