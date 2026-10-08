From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] geobug: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:06 +0000
Message-ID: <571869.patch.fba336125408@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/fba336125408eaadd43ed94b243d02354ecb7787
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geobug/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ge/geobug/package.nix b/pkgs/by-name/ge/geobug/package.nix
index da3eac02e641..db3e5fa3e555 100644
--- a/pkgs/by-name/ge/geobug/package.nix
+++ b/pkgs/by-name/ge/geobug/package.nix
@@ -43,8 +43,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "geobug"
   ];
 
-  __structuredAttrs = true;
-
   meta = {
     description = "Adaptive GeoClue client";
     longDescription = ''
