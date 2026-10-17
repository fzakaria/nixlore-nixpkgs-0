From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/49] minuspod: remove redundant __structuredAttrs
Date: Sat, 17 Oct 2026 12:31:59 +0000
Message-ID: <575230.patch.dcb0a0210462@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/dcb0a0210462c87da81e42532b3a4c520ded7b46
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minuspod/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/mi/minuspod/package.nix b/pkgs/by-name/mi/minuspod/package.nix
index 1c418dfb169f..52f319036c26 100644
--- a/pkgs/by-name/mi/minuspod/package.nix
+++ b/pkgs/by-name/mi/minuspod/package.nix
@@ -70,8 +70,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   inherit version src;
   format = "other";
 
-  __structuredAttrs = true;
-
   dontConfigure = true;
   dontBuild = true;
 
