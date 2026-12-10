From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra-extensions.findcrypt: 3.1.11 -> 3.2.0
Date: Thu, 10 Dec 2026 04:56:37 +0000
Message-ID: <600163.patch.87561a2febbe@nixpkgs.nixlore.dev>
In-Reply-To: <600163@nixpkgs.nixlore.dev>
References: <600163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600163/commits/87561a2febbe9a2c118f21535498e6e29a05242c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghidra/extensions/findcrypt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/ghidra/extensions/findcrypt/default.nix b/pkgs/by-name/gh/ghidra/extensions/findcrypt/default.nix
index 7b27677b1223..5655f39934a0 100644
--- a/pkgs/by-name/gh/ghidra/extensions/findcrypt/default.nix
+++ b/pkgs/by-name/gh/ghidra/extensions/findcrypt/default.nix
@@ -5,13 +5,13 @@
 }:
 buildGhidraExtension (finalAttrs: {
   pname = "findcrypt";
-  version = "3.1.11";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "antoniovazquezblanco";
     repo = "GhidraFindcrypt";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-3bg/2UkSS2wCcC9GRDBKfAUNn9jcQIcNHxKsIyFGZQo=";
+    hash = "sha256-6QtvzJF1SoDnwf3Nzg3xDMSHbOTCC48TfxkNm9TOEAs=";
   };
 
   meta = {
