From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] python3Packages.spsdk-mcu-link: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:57:19 +0000
Message-ID: <572961.patch.9e8eca3218df@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/9e8eca3218df62f05ac7543f8a120c79391f0082
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spsdk-mcu-link/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/spsdk-mcu-link/default.nix b/pkgs/development/python-modules/spsdk-mcu-link/default.nix
index ecba18a9a62e..5071871341d7 100644
--- a/pkgs/development/python-modules/spsdk-mcu-link/default.nix
+++ b/pkgs/development/python-modules/spsdk-mcu-link/default.nix
@@ -24,7 +24,6 @@ buildPythonPackage (finalAttrs: {
   pname = "spsdk-mcu-link";
   version = "0.6.18";
   pyproject = true;
-  __structuredAttrs = true;
 
   # Latest tag missing on GitHub
   src = fetchPypi {
