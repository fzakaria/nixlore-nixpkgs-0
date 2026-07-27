From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman-compose: drop pypaBuildHook
Date: Mon, 27 Jul 2026 20:16:38 +0000
Message-ID: <546420.patch.428d923acb17@nixpkgs.nixlore.dev>
In-Reply-To: <546420@nixpkgs.nixlore.dev>
References: <546420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546420/commits/428d923acb176924c12aadabac86f08c099d3931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea why and for what it could be useful, but it propagates
wheel and seems rather smelly code style.
---
 pkgs/by-name/po/podman-compose/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/po/podman-compose/package.nix b/pkgs/by-name/po/podman-compose/package.nix
index b3c452607184..229ae6d048b5 100644
--- a/pkgs/by-name/po/podman-compose/package.nix
+++ b/pkgs/by-name/po/podman-compose/package.nix
@@ -25,8 +25,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pyyaml
   ];
 
-  propagatedBuildInputs = [ python3Packages.pypaBuildHook ];
-
   nativeCheckInputs = with python3Packages; [
     pytestCheckHook
     parameterized
