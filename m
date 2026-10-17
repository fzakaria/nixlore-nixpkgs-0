From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/49] python3Packages.draccus: remove redundant structuredAttrs
Date: Sat, 17 Oct 2026 12:31:24 +0000
Message-ID: <575230.patch.43252e90199e@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/43252e90199e53c68a99aa84b60490719165092d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/draccus/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/draccus/default.nix b/pkgs/development/python-modules/draccus/default.nix
index a53c25d1e24f..f08a36f7a742 100644
--- a/pkgs/development/python-modules/draccus/default.nix
+++ b/pkgs/development/python-modules/draccus/default.nix
@@ -21,7 +21,6 @@ buildPythonPackage (finalAttrs: {
   pname = "draccus";
   version = "0.11.6";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "marin-community";
