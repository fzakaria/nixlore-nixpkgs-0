From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] lsplug: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:42 +0000
Message-ID: <571869.patch.626d06d50499@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/626d06d5049910c086261c703a81f34c9295b032
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsplug/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ls/lsplug/package.nix b/pkgs/by-name/ls/lsplug/package.nix
index 23ac2a7f9adc..d576dc4aceb8 100644
--- a/pkgs/by-name/ls/lsplug/package.nix
+++ b/pkgs/by-name/ls/lsplug/package.nix
@@ -24,8 +24,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "lsplug"
   ];
 
-  __structuredAttrs = true;
-
   meta = {
     description = "Replacement for lsusb that shows more useful info and less useless info";
     homepage = "https://git.sr.ht/~martijnbraam/lsplug";
