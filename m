From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] file: enable structuredAttrs
Date: Sun, 02 Aug 2026 19:55:33 +0000
Message-ID: <548539.patch.b9d04fdfe732@nixpkgs.nixlore.dev>
In-Reply-To: <548539@nixpkgs.nixlore.dev>
References: <548539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548539/commits/b9d04fdfe732063e5d0b8395011cedb95a3b9741
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/file/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
index 0fae703c4c4a..99786b8e4dd7 100644
--- a/pkgs/tools/misc/file/default.nix
+++ b/pkgs/tools/misc/file/default.nix
@@ -58,6 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://darwinsys.com/file";
     description = "Program that shows the type of files";
