From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-12-03 -> 2026-12-04
Date: Fri, 04 Dec 2026 22:06:19 +0000
Message-ID: <597688.patch.117b99dcfc19@nixpkgs.nixlore.dev>
In-Reply-To: <597688@nixpkgs.nixlore.dev>
References: <597688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597688/commits/117b99dcfc192ed1b08062ff5c231dff92d79e39
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/2026-12-03...2026-12-04
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index 942230a0647a..27bc01860c37 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-12-03";
+  version = "2026-12-04";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-+/NFHeXpUq0hsUEicn4guB5hv7PH+hj5NhyQIeHyO9w=";
+    hash = "sha256-gN0Am+8pnKq+/Nppcbwn1i1zehlY+U0539D3dasQCQU=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
