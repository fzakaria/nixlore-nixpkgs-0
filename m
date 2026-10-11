From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python3Packages.tlparse: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:58:51 +0000
Message-ID: <572961.patch.92625fd41d4c@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/92625fd41d4c0bc5c5e44356a8ff1bfbd1a7da29
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tlparse/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/tlparse/default.nix b/pkgs/development/python-modules/tlparse/default.nix
index 3093b0f0c32d..df745047cba2 100644
--- a/pkgs/development/python-modules/tlparse/default.nix
+++ b/pkgs/development/python-modules/tlparse/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage (finalAttrs: {
   pname = "tlparse";
   version = "0.4.8";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "meta-pytorch";
