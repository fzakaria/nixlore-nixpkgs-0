From: "Holiu618" <165534185+Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notepad-next: 0.14 -> 0.15
Date: Tue, 22 Sep 2026 10:18:22 +0000
Message-ID: <565805.patch.47d6856d9b26@nixpkgs.nixlore.dev>
In-Reply-To: <565805@nixpkgs.nixlore.dev>
References: <565805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565805/commits/47d6856d9b262385a33375536020990158d5df8a
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dail8859/NotepadNext/compare/v0.14...v0.15
---
 pkgs/by-name/no/notepad-next/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/notepad-next/package.nix b/pkgs/by-name/no/notepad-next/package.nix
index 7dff6f6b78ac..414a53a0aece 100644
--- a/pkgs/by-name/no/notepad-next/package.nix
+++ b/pkgs/by-name/no/notepad-next/package.nix
@@ -37,13 +37,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "notepad-next";
-  version = "0.14";
+  version = "0.15";
 
   src = fetchFromGitHub {
     owner = "dail8859";
     repo = "NotepadNext";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XVwB8y3SrVmw0/PhvkpUDirm4QZ4ltKjDcyJOdS+1CU=";
+    hash = "sha256-FqmeB8hEL4STgOoaJD7uZOXNAwiuk/PK+0+UW8eBNAM=";
     # External dependencies - https://github.com/dail8859/NotepadNext/issues/135
     fetchSubmodules = true;
   };
