From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/48] python3Packages.hatchling: enable structuredAttrs
Date: Mon, 27 Jul 2026 10:42:58 +0000
Message-ID: <546248.patch.0ac9813d66fb@nixpkgs.nixlore.dev>
In-Reply-To: <546248@nixpkgs.nixlore.dev>
References: <546248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546248/commits/0ac9813d66fbe50fe99272783e0d66110c69ccc5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hatchling/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/hatchling/default.nix b/pkgs/development/python-modules/hatchling/default.nix
index 217361b822d3..c1cf85c02403 100644
--- a/pkgs/development/python-modules/hatchling/default.nix
+++ b/pkgs/development/python-modules/hatchling/default.nix
@@ -63,6 +63,8 @@ buildPythonPackage (finalAttrs: {
     runHook postCheck
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Modern, extensible Python build backend";
     mainProgram = "hatchling";
