From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/52] geobug: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:22 +0000
Message-ID: <564645.patch.4faa9ea3f1ba@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/4faa9ea3f1ba0e7e350b6df3ddbe377911711744
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geobug/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ge/geobug/package.nix b/pkgs/by-name/ge/geobug/package.nix
index f211688b96d8..da3eac02e641 100644
--- a/pkgs/by-name/ge/geobug/package.nix
+++ b/pkgs/by-name/ge/geobug/package.nix
@@ -43,8 +43,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "geobug"
   ];
 
-  strictDeps = true;
-
   __structuredAttrs = true;
 
   meta = {
