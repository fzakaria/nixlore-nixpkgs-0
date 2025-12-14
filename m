From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yatas: 1.5.1 -> 1.6.1
Date: Sun, 14 Dec 2025 15:24:29 +0000
Message-ID: <470765.patch.d569f067ddea@nixpkgs.nixlore.dev>
In-Reply-To: <470765@nixpkgs.nixlore.dev>
References: <470765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470765/commits/d569f067ddea66f537e06eb187c7fd414c1325e5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/padok-team/YATAS/compare/v1.5.1...v1.6.1

Changelog: https://github.com/padok-team/YATAS/releases/tag/v1.6.1
---
 pkgs/by-name/ya/yatas/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yatas/package.nix b/pkgs/by-name/ya/yatas/package.nix
index d9b9b23854e8..7627f9cbca5f 100644
--- a/pkgs/by-name/ya/yatas/package.nix
+++ b/pkgs/by-name/ya/yatas/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "yatas";
-  version = "1.5.1";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "padok-team";
     repo = "YATAS";
     tag = "v${version}";
-    hash = "sha256-gw4aZ7SLUz5WLUb1z4zDtI6Ca0tEWhE5wobp5NRvjkg=";
+    hash = "sha256-fkMrQqHtlZWoJZgSu1KeZ+p1pWXFUYYIUOkvd/DHx8k=";
   };
 
-  vendorHash = "sha256-zp5EVJe5Q6o6C0CZ8u+oEFEOy0NU5SgVN+cSc6A/jZ4=";
+  vendorHash = "sha256-NJO/eankcoM9FsYz7jop1tY0ueeNyVG2TEip5F46haI=";
 
   meta = {
     description = "Tool to audit AWS infrastructure for misconfiguration or potential security issues";
