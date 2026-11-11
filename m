From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_27: 1.27.3 -> 1.27.4
Date: Wed, 11 Nov 2026 22:35:43 +0000
Message-ID: <586946.patch.640cc451535b@nixpkgs.nixlore.dev>
In-Reply-To: <586946@nixpkgs.nixlore.dev>
References: <586946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586946/commits/640cc451535b5d78d492b346c96f7c7ffd2033a3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

announcement: https://groups.google.com/g/golang-announce/c/iY8TY0wWgbM
changelog: https://go.dev/doc/devel/release#go1.27.minor
diff: https://github.com/golang/go/compare/go1.27.3...go1.27.4

Fixes: CVE-2026-97054, CVE-2026-97033, CVE-2026-97034, CVE-2026-97035,
CVE-2026-97036, CVE-2026-97036, CVE-2026-97038, CVE-2026-97039,
CVE-2026-97040, CVE-2026-97041, CVE-2026-97042, CVE-2026-97043

(cherry picked from commit 744950679880b9d952bff03fa87bb295b838ed4b)
---
 pkgs/development/compilers/go/1.27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.27.nix b/pkgs/development/compilers/go/1.27.nix
index 0bdabbc7b0bb..785da5bce8fa 100644
--- a/pkgs/development/compilers/go/1.27.nix
+++ b/pkgs/development/compilers/go/1.27.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.27.3";
+  version = "1.27.4";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-bndJA1zzYPBrJXXRYup535/ajvZxiJ5cN1+OUHd/Jrs=";
+    hash = "sha256-c8+4VxrsDAEXdofbhxY9Rqog6XeWcncokaoXZU2aYJk=";
   };
 
   strictDeps = true;
