From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_27: 1.27.3 -> 1.27.4
Date: Tue, 10 Nov 2026 17:25:02 +0000
Message-ID: <586269.patch.744950679880@nixpkgs.nixlore.dev>
In-Reply-To: <586269@nixpkgs.nixlore.dev>
References: <586269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586269/commits/744950679880b9d952bff03fa87bb295b838ed4b
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

announcement: https://groups.google.com/g/golang-announce/c/iY8TY0wWgbM
changelog: https://go.dev/doc/devel/release#go1.27.minor
diff: https://github.com/golang/go/compare/go1.27.3...go1.27.4

Fixes: CVE-2026-97054, CVE-2026-97033, CVE-2026-97034, CVE-2026-97035,
CVE-2026-97036, CVE-2026-97036, CVE-2026-97038, CVE-2026-97039,
CVE-2026-97040, CVE-2026-97041, CVE-2026-97042, CVE-2026-97043
---
 pkgs/development/compilers/go/1.27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.27.nix b/pkgs/development/compilers/go/1.27.nix
index 04d0346b8fe7..58182dae766b 100644
--- a/pkgs/development/compilers/go/1.27.nix
+++ b/pkgs/development/compilers/go/1.27.nix
@@ -20,11 +20,11 @@ let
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
