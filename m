From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] python3Packages.tlv8: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:58:52 +0000
Message-ID: <572961.patch.29b0d4e39148@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/29b0d4e39148e160849369873732657d81f23654
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tlv8/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/tlv8/default.nix b/pkgs/development/python-modules/tlv8/default.nix
index 0a08f00eb6ff..29fd8af309bf 100644
--- a/pkgs/development/python-modules/tlv8/default.nix
+++ b/pkgs/development/python-modules/tlv8/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage (finalAttrs: {
   version = "0.10.0";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   # pypi does not contain test files
   src = fetchFromGitHub {
     owner = "jlusiardi";
