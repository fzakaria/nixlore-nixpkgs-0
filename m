From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irrd: 4.5.0b1 -> 4.5.0b2
Date: Wed, 10 Dec 2025 09:31:57 +0000
Message-ID: <469540.patch.d9853b56d2e8@nixpkgs.nixlore.dev>
In-Reply-To: <469540@nixpkgs.nixlore.dev>
References: <469540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469540/commits/d9853b56d2e80f5e8180dafd9661f07336cd9cf4
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/irrdnet/irrd/compare/v4.5.0b1...v4.5.0b2
---
 pkgs/by-name/ir/irrd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ir/irrd/package.nix b/pkgs/by-name/ir/irrd/package.nix
index b9d5343b0031..a7378039daf6 100644
--- a/pkgs/by-name/ir/irrd/package.nix
+++ b/pkgs/by-name/ir/irrd/package.nix
@@ -41,14 +41,14 @@ in
 
 py.pkgs.buildPythonPackage rec {
   pname = "irrd";
-  version = "4.5.0b1";
+  version = "4.5.0b2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "irrdnet";
     repo = "irrd";
     rev = "v${version}";
-    hash = "sha256-Hr/PbC4N/yrYeQ7bTfqIchDFmaL3c4afxV1XS7FR1F8=";
+    hash = "sha256-MMacxjF0LLSdInSwXwpHJUTdUQJ6sl4yu83vWR/A4Jc=";
   };
 
   postPatch = ''
