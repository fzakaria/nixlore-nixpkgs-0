From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylru: 1.2.1 -> 1.2.2
Date: Mon, 23 Mar 2026 23:30:13 +0000
Message-ID: <502857.patch.59375b1c2342@nixpkgs.nixlore.dev>
In-Reply-To: <502857@nixpkgs.nixlore.dev>
References: <502857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502857/commits/59375b1c2342caf03147309bea63238ed1e34e18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylru/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylru/default.nix b/pkgs/development/python-modules/pylru/default.nix
index 65eaa41565a2..413e326d710e 100644
--- a/pkgs/development/python-modules/pylru/default.nix
+++ b/pkgs/development/python-modules/pylru/default.nix
@@ -6,14 +6,14 @@
 
 buildPythonPackage rec {
   pname = "pylru";
-  version = "1.2.1";
+  version = "1.2.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "jlhutch";
     repo = "pylru";
     rev = "v${version}";
-    hash = "sha256-dTYiD+/zt0ZSP+sefYyeD87To1nRXyoFodlBg8pm1YE=";
+    hash = "sha256-TShFfwcF1FfIORzv71hTL4RGAIFh5Dxb+J3mpe1ovn4=";
   };
 
   # Check with the next release if tests are ready
