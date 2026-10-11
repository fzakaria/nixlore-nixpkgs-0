From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python3Packages.supervision: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:58:07 +0000
Message-ID: <572961.patch.5b4a34e7cddf@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/5b4a34e7cddf041d7db23e7f018f5e23d530ca0c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/supervision/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/supervision/default.nix b/pkgs/development/python-modules/supervision/default.nix
index bdcad6fee788..6a356c76bc8f 100644
--- a/pkgs/development/python-modules/supervision/default.nix
+++ b/pkgs/development/python-modules/supervision/default.nix
@@ -23,7 +23,6 @@ buildPythonPackage (finalAttrs: {
   pname = "supervision";
   version = "0.29.1";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "roboflow";
