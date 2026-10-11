From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] python3Packages.textual: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:58:38 +0000
Message-ID: <572961.patch.13fe40006998@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/13fe400069982ac83fe87cc031124ed743256bd2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textual/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
index 015681cba90c..263497581b10 100644
--- a/pkgs/development/python-modules/textual/default.nix
+++ b/pkgs/development/python-modules/textual/default.nix
@@ -39,7 +39,6 @@ buildPythonPackage (finalAttrs: {
   pname = "textual";
   version = "8.2.8";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Textualize";
