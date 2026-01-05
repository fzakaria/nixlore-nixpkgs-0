From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_005/100]_temporal:_1.29.1_=E2=86=92_1.29.2?=
Date: Mon, 05 Jan 2026 20:58:56 +0000
Message-ID: <477278.patch.b1a31e79797a@nixpkgs.nixlore.dev>
In-Reply-To: <477278@nixpkgs.nixlore.dev>
References: <477278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477278/commits/b1a31e79797a5f2586002a44e86f4bda8e61aea3
X-GitHub-Login: c3lphie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: CVE-2025-14987 CVE-2025-14986

Changes: https://github.com/temporalio/temporal/compare/v1.29.1...v1.29.2
(cherry picked from commit 335f983ba77ffff4db0755e60a655d0f5a6ab3e1)
---
 pkgs/by-name/te/temporal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/temporal/package.nix b/pkgs/by-name/te/temporal/package.nix
index 85ca39845bb7..f2cc1a5cc3ec 100644
--- a/pkgs/by-name/te/temporal/package.nix
+++ b/pkgs/by-name/te/temporal/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule rec {
   pname = "temporal";
-  version = "1.29.1";
+  version = "1.29.2";
 
   src = fetchFromGitHub {
     owner = "temporalio";
     repo = "temporal";
     rev = "v${version}";
-    hash = "sha256-rUm1zHxM0KYPgKpK7w0XLU7aF3H6sECgSe/UtbNdgJM=";
+    hash = "sha256-WiiezZ/2FgRte4BStIGHQhb5bHtfldi3TaIRG0xFtW0=";
   };
 
   vendorHash = "sha256-HW2j8swbaWwU1i3udqlT8VyFreML6ZH14zWxF8L5NTQ=";
