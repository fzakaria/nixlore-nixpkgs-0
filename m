From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] open-webui: 0.9.2-> 0.9.4
Date: Sat, 16 May 2026 13:04:20 +0000
Message-ID: <520908.patch.a1312ab40c77@nixpkgs.nixlore.dev>
In-Reply-To: <520908@nixpkgs.nixlore.dev>
References: <520908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520908/commits/a1312ab40c77b7c4891e19b62a1559341cf2fcf6
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/open-webui/open-webui/compare/v0.9.2...v0.9.4

Changelog: https://github.com/open-webui/open-webui/blob/v0.9.4/CHANGELOG.md
(cherry picked from commit be503645aa125b6568e29375262f6f54f32a900c)
---
 pkgs/by-name/op/open-webui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index d959271bcbfc..78e694468196 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -9,13 +9,13 @@
 }:
 let
   pname = "open-webui";
-  version = "0.9.2";
+  version = "0.9.4";
 
   src = fetchFromGitHub {
     owner = "open-webui";
     repo = "open-webui";
     tag = "v${version}";
-    hash = "sha256-NiB8V7B5H57t4NjKlAcQdK1E1dfS3nc/+8tWbSE3MBQ=";
+    hash = "sha256-J0B/N4Bb7lRK4/BiILliy/Gw7FayM3liG+4NiskOq9U=";
   };
 
   frontend = buildNpmPackage rec {
@@ -32,7 +32,7 @@ let
       url = "https://github.com/pyodide/pyodide/releases/download/${pyodideVersion}/pyodide-${pyodideVersion}.tar.bz2";
     };
 
-    npmDepsHash = "sha256-8bsC6LM+v7RTbhAjGYHKClKoiC/rLhzt+UGVp3CVDB0=";
+    npmDepsHash = "sha256-jPGSJ+f5xuhnB4E9/FlgQkC37W6Yw2aGh8O8f8ajVC4=";
 
     # See https://github.com/open-webui/open-webui/issues/15880
     npmFlags = [
