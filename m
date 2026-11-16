From: "Mike Nerone" <mike@nerone.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmux: 0.64.22 -> 0.65.2.2
Date: Mon, 16 Nov 2026 17:00:03 +0000
Message-ID: <589096.patch.0e94dbe7f846@nixpkgs.nixlore.dev>
In-Reply-To: <589096@nixpkgs.nixlore.dev>
References: <589096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589096/commits/0e94dbe7f84660f97d04a7c986f8d56ffadfe21b
X-GitHub-Login: mikenerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/manaflow-ai/cmux/compare/v0.64.22...v0.65.2.2

Changelog: https://github.com/manaflow-ai/cmux/releases/tag/v0.65.2.2
---
 pkgs/by-name/cm/cmux/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cm/cmux/package.nix b/pkgs/by-name/cm/cmux/package.nix
index f7a5593a6e11..85b813daa3b5 100644
--- a/pkgs/by-name/cm/cmux/package.nix
+++ b/pkgs/by-name/cm/cmux/package.nix
@@ -9,14 +9,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cmux";
-  version = "0.64.22";
+  version = "0.65.2.2";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://github.com/manaflow-ai/cmux/releases/download/v${finalAttrs.version}/cmux-macos.dmg";
-    hash = "sha256-/RSNujUZ/n0wiEQInOTQYrF3ObpkViPwWPZ6ZHmM6iU=";
+    hash = "sha256-GOiEjhnU4I/wrvsw8YD9s+r7PzLws2E5Q1GljlBdOX8=";
   };
 
   nativeBuildInputs = [
