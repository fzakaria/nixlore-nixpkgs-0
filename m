From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-11-12 -> 2026-11-23
Date: Tue, 24 Nov 2026 12:42:34 +0000
Message-ID: <592552.patch.7a9e576dd29e@nixpkgs.nixlore.dev>
In-Reply-To: <592552@nixpkgs.nixlore.dev>
References: <592552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592552/commits/7a9e576dd29e1e3c72207e3fd6904fea39591ffa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/2026-11-12...2026-11-23
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index bc5dcb7e7d0a..b985bb2b9275 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-11-12";
+  version = "2026-11-23";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-dQGYtM8sNpWwyOhfxIdwo1WxLnbVq3VairL13Yl1b68=";
+    hash = "sha256-Z98IJkopXvjMnMruYKAp/YyIU4XZs0C0cAJO+f9knes=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
