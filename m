From: "Robert Sliwinski" <r@sliwi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openscap: 1.4.2 -> 1.4.6
Date: Thu, 10 Dec 2026 20:00:33 +0000
Message-ID: <600474.patch.9b559650402a@nixpkgs.nixlore.dev>
In-Reply-To: <600474@nixpkgs.nixlore.dev>
References: <600474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600474/commits/9b559650402a3ff6fbc3dedeeb3fadaff26cb43f
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/OpenSCAP/openscap/releases/tag/1.4.6
---
 pkgs/by-name/op/openscap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openscap/package.nix b/pkgs/by-name/op/openscap/package.nix
index d4e859b0b258..701bc511dcf3 100644
--- a/pkgs/by-name/op/openscap/package.nix
+++ b/pkgs/by-name/op/openscap/package.nix
@@ -40,13 +40,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openscap";
-  version = "1.4.2";
+  version = "1.4.6";
 
   src = fetchFromGitHub {
     owner = "OpenSCAP";
     repo = "openscap";
     rev = finalAttrs.version;
-    hash = "sha256-AOldgYS8qMOLB/Nm2/O0obdDOrefSrubTETb50f3Gv8=";
+    hash = "sha256-8v3psAw5QygW6gr/C+ksYJkfXK39q7Yc8mM6uJqoviM=";
   };
 
   strictDeps = true;
