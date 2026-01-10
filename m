From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iterable-io: 1.0.0 -> 1.0.1
Date: Sat, 10 Jan 2026 15:07:04 +0000
Message-ID: <478745.patch.fc48e8729c75@nixpkgs.nixlore.dev>
In-Reply-To: <478745@nixpkgs.nixlore.dev>
References: <478745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478745/commits/fc48e8729c75217b19dcdf77dde0fe8d16ee8ba7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iterable-io/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iterable-io/default.nix b/pkgs/development/python-modules/iterable-io/default.nix
index 4c5dd6fd9dcd..02d5884d8501 100644
--- a/pkgs/development/python-modules/iterable-io/default.nix
+++ b/pkgs/development/python-modules/iterable-io/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "iterable-io";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "pR0Ps";
     repo = "iterable-io";
     tag = "v${version}";
-    hash = "sha256-+PSINKS7/FeGHYvkOASA5m+1pBpKfURfylZ8CwKijgA=";
+    hash = "sha256-mS8x3M0DNnwW6Ov3TG8b2J702rjOnZT9r38fsIUXkro=";
   };
 
   nativeBuildInputs = [ setuptools ];
