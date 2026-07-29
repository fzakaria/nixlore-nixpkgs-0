From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onnxruntime: 1.27.1 -> 1.28.0
Date: Wed, 29 Jul 2026 08:26:10 +0000
Message-ID: <547007.patch.2aabbbab3ff7@nixpkgs.nixlore.dev>
In-Reply-To: <547007@nixpkgs.nixlore.dev>
References: <547007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547007/commits/2aabbbab3ff75334d2eb8d84293eefaf84ffd44f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/onnxruntime/compare/v1.27.1...v1.28.0

Changelog: https://github.com/microsoft/onnxruntime/releases/tag/v1.28.0
---
 pkgs/by-name/on/onnxruntime/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index b1a972d4d220..acd1542b082f 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -112,14 +112,14 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "onnxruntime";
-  version = "1.27.1";
+  version = "1.28.0";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "onnxruntime";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-i2u/JnfbJ/srsZY3ATb2YsBBXEhTGhatsr3+9eHVV3M=";
+    hash = "sha256-ATVwrWZFv7+inhDG7MbN9XJTRBtiGhjmqY5ar4+pCHs=";
   };
 
   patches = [
