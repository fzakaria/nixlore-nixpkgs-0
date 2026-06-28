From: "ultsaza" <torimitsu.s.aa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex: 0.142.2 -> 0.142.3
Date: Sun, 28 Jun 2026 18:05:46 +0000
Message-ID: <536387.patch.cdc182f67c30@nixpkgs.nixlore.dev>
In-Reply-To: <536387@nixpkgs.nixlore.dev>
References: <536387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536387/commits/cdc182f67c30d8f1feffafe967b4d0ccb615a2f4
X-GitHub-Login: ultsaza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 4dded060e51a..ddce6625ad54 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -26,13 +26,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex";
-  version = "0.142.2";
+  version = "0.142.3";
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "codex";
     tag = "rust-v${finalAttrs.version}";
-    hash = "sha256-580LZSn3+lqyW5x7zkVX0TjW+d6apb/P1eG4q586dio=";
+    hash = "sha256-dxkyaWpgzqpAVFojDYQ6JpMPNBIX+d7xjIyLic4Cs8A=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/codex-rs";
