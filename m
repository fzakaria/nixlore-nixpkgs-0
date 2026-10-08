From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] dumpyara: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:46:56 +0000
Message-ID: <571869.patch.891e7f56bd71@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/891e7f56bd7134249be42892932613350d18ac2a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dumpyara/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/du/dumpyara/package.nix b/pkgs/by-name/du/dumpyara/package.nix
index e767ee2548f2..28745dbfbf18 100644
--- a/pkgs/by-name/du/dumpyara/package.nix
+++ b/pkgs/by-name/du/dumpyara/package.nix
@@ -71,8 +71,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
-  __structuredAttrs = true;
-
   meta = {
     description = "Android firmware dumper";
     homepage = "https://github.com/sebaubuntu-python/dumpyara";
