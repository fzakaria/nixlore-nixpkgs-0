From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-12-01 -> 2026-12-02
Date: Thu, 03 Dec 2026 08:12:51 +0000
Message-ID: <596964.patch.bda566a376a6@nixpkgs.nixlore.dev>
In-Reply-To: <596964@nixpkgs.nixlore.dev>
References: <596964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596964/commits/bda566a376a68a3b3c87b06fbc2825fd1f8baccf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/2026-12-01...2026-12-02
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index d7adb5ae6e08..d2fcb0de1fce 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-12-01";
+  version = "2026-12-02";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-0vDVrGO7q+9a/YnyohrdTCF/bjGpZYQw2WCrfdF7d4A=";
+    hash = "sha256-r1oqbXJxu2QuCERERBCvp3g7vutZCpWU5m8ONk+x5d0=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
