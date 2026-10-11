From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] python3Packages.strictyaml: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:57:59 +0000
Message-ID: <572961.patch.2e68d102bd9d@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/2e68d102bd9d0fa986e58782f0b49a2434041618
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/strictyaml/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/strictyaml/default.nix b/pkgs/development/python-modules/strictyaml/default.nix
index 8abbc899bd1e..0a29fff37b0b 100644
--- a/pkgs/development/python-modules/strictyaml/default.nix
+++ b/pkgs/development/python-modules/strictyaml/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage (finalAttrs: {
   version = "1.7.3";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     hash = "sha256-IvhUpfyrQrXduoAwoOS+UcqJrwJnlhyNbPqGOVWGxAc=";
