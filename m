From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-update: 1.13.1 -> 1.14.0
Date: Sat, 13 Dec 2025 19:49:44 +0000
Message-ID: <470529.patch.b13f0695cd4d@nixpkgs.nixlore.dev>
In-Reply-To: <470529@nixpkgs.nixlore.dev>
References: <470529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470529/commits/b13f0695cd4df89fe6316ef17170dc5c334ecc90
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Mic92/nix-update/compare/1.13.1...v1.14.0

Changelog: https://github.com/Mic92/nix-update/releases/tag/v1.14.0
(cherry picked from commit 4b451575d4a4695ab74cd7fad088e1e65c8309df)
---
 pkgs/by-name/ni/nix-update/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nix-update/package.nix b/pkgs/by-name/ni/nix-update/package.nix
index d005fd639f5c..8d1f0c39f12c 100644
--- a/pkgs/by-name/ni/nix-update/package.nix
+++ b/pkgs/by-name/ni/nix-update/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "nix-update";
-  version = "1.13.1";
+  version = "1.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = "nix-update";
-    tag = version;
-    hash = "sha256-b/Ymvz4Un67j7UulzBJtmKrwcchpEE/si/QOn/m8m80=";
+    tag = "v${version}";
+    hash = "sha256-l6EvOXUZcbx712WYN3L4y8Qdim9sEISH06CWxgav6cQ=";
   };
 
   build-system = [ python3Packages.setuptools ];
