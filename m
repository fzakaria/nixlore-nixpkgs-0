From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runapp: 0.4.1 -> 0.5.0
Date: Mon, 02 Feb 2026 18:20:09 +0000
Message-ID: <486352.patch.d2c11dce614f@nixpkgs.nixlore.dev>
In-Reply-To: <486352@nixpkgs.nixlore.dev>
References: <486352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486352/commits/d2c11dce614fedb87b58977428a93dd9c2b3b956
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runapp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/runapp/package.nix b/pkgs/by-name/ru/runapp/package.nix
index 4a255a51bbd4..2be5bdb336c9 100644
--- a/pkgs/by-name/ru/runapp/package.nix
+++ b/pkgs/by-name/ru/runapp/package.nix
@@ -8,13 +8,13 @@
 }:
 gcc15Stdenv.mkDerivation (finalAttrs: {
   pname = "runapp";
-  version = "0.4.1";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "c4rlo";
     repo = "runapp";
     tag = finalAttrs.version;
-    hash = "sha256-+dIawnBTf8QU0dv93NQUCgW60BrlUXljaoNnRQjfJZQ=";
+    hash = "sha256-/i3IJf/KWfYmu9ISp97au5hAhcZCVDhb/t6cyat0JlE=";
   };
 
   strictDeps = true;
