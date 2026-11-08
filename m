From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/59] python3Packages.iso4217parse: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:38 +0000
Message-ID: <584769.patch.f32d19a78ffc@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/f32d19a78ffc3698f3b469b469a3d3c7a6921ab9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iso4217parse/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/iso4217parse/default.nix b/pkgs/development/python-modules/iso4217parse/default.nix
index 25e6d1f28dcd..3da757c45559 100644
--- a/pkgs/development/python-modules/iso4217parse/default.nix
+++ b/pkgs/development/python-modules/iso4217parse/default.nix
@@ -14,7 +14,6 @@ buildPythonPackage (finalAttrs: {
   pname = "iso4217parse";
   version = "0.6.2-unstable-2026-09-08";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tammoippen";
