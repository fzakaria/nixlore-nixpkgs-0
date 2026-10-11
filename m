From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python3Packages.starfile: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:57:44 +0000
Message-ID: <572961.patch.a7f9e7b64523@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/a7f9e7b64523bffb866656c5a92e4ca72d487828
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/starfile/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/starfile/default.nix b/pkgs/development/python-modules/starfile/default.nix
index 97ecdca4f31f..6116ae14078a 100644
--- a/pkgs/development/python-modules/starfile/default.nix
+++ b/pkgs/development/python-modules/starfile/default.nix
@@ -20,7 +20,6 @@ buildPythonPackage (finalAttrs: {
   pname = "starfile";
   version = "0.5.13";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "teamtomo";
