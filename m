From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/48] python3Packages.idna: enable structuredAttrs
Date: Mon, 27 Jul 2026 10:42:53 +0000
Message-ID: <546248.patch.94faa56a1a2f@nixpkgs.nixlore.dev>
In-Reply-To: <546248@nixpkgs.nixlore.dev>
References: <546248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546248/commits/94faa56a1a2fea2d7c6ce1bdce5299193f2421e2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/idna/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/idna/default.nix b/pkgs/development/python-modules/idna/default.nix
index a8bda9b6f28f..fbedffc42f14 100644
--- a/pkgs/development/python-modules/idna/default.nix
+++ b/pkgs/development/python-modules/idna/default.nix
@@ -24,6 +24,8 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/kjd/idna/";
     changelog = "https://github.com/kjd/idna/blob/${finalAttrs.src.tag}/HISTORY.md";
