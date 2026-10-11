From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.stackit-ske: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:57:43 +0000
Message-ID: <572961.patch.d7d3a0cad674@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/d7d3a0cad674427754c34e7998de3ecf6f1e440e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stackit-ske/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/stackit-ske/default.nix b/pkgs/development/python-modules/stackit-ske/default.nix
index 559590f0ea86..f9ba56ce937a 100644
--- a/pkgs/development/python-modules/stackit-ske/default.nix
+++ b/pkgs/development/python-modules/stackit-ske/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage (finalAttrs: {
   version = "1.13.0";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchPypi {
     pname = "stackit_ske";
     inherit (finalAttrs) version;
