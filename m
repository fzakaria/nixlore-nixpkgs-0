From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.intesis-gw-modbus: 0.3.1 -> 0.3.2
Date: Sat, 28 Nov 2026 00:43:05 +0000
Message-ID: <594409.patch.fed4f3c115b8@nixpkgs.nixlore.dev>
In-Reply-To: <594409@nixpkgs.nixlore.dev>
References: <594409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594409/commits/fed4f3c115b8c8c51ad326e18616a9503d36d57c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/intesis-gw-modbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/intesis-gw-modbus/default.nix b/pkgs/development/python-modules/intesis-gw-modbus/default.nix
index a6b9167a5495..7e4aef964b13 100644
--- a/pkgs/development/python-modules/intesis-gw-modbus/default.nix
+++ b/pkgs/development/python-modules/intesis-gw-modbus/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "intesis-gw-modbus";
-  version = "0.3.1";
+  version = "0.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TimoPtr";
     repo = "intesis-gw-modbus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VtxH3YezAUjFdxrrpRlgCnVATeZDb37xg7b228jhC/c=";
+    hash = "sha256-HaNop9NDsEn0FjpT+Skff7KzOaw3ZtSyJBN8pCURMY0=";
   };
 
   postPatch = ''
