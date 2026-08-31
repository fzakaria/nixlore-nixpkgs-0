From: "Samiser" <github@me.samiser.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noctalia-greeter: 1.2.1 -> 1.3.0
Date: Mon, 31 Aug 2026 20:04:57 +0000
Message-ID: <558523.patch.8a07a58cd342@nixpkgs.nixlore.dev>
In-Reply-To: <558523@nixpkgs.nixlore.dev>
References: <558523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558523/commits/8a07a58cd342d004386ab814470a1fb183628137
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/noctalia-dev/noctalia-greeter/compare/v1.2.1...v1.3.0
---
 pkgs/by-name/no/noctalia-greeter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/noctalia-greeter/package.nix b/pkgs/by-name/no/noctalia-greeter/package.nix
index 2025ae76565b..d17cd2d254d0 100644
--- a/pkgs/by-name/no/noctalia-greeter/package.nix
+++ b/pkgs/by-name/no/noctalia-greeter/package.nix
@@ -30,7 +30,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "noctalia-greeter";
-  version = "1.2.1";
+  version = "1.3.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "noctalia-dev";
     repo = "noctalia-greeter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k/qCnifAoBqpHkRPYn6nUfEoRV1HXac01+Fh4aouWIE=";
+    hash = "sha256-veowX6t9Vo6nV6BzJ3YKSUDXgfgX8k8yHccd+6fYlBo=";
   };
 
   nativeBuildInputs = [
