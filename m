From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] session-desktop: 1.18.3 -> 1.18.4
Date: Fri, 13 Nov 2026 19:49:11 +0000
Message-ID: <587815.patch.fcb95bf0d2b9@nixpkgs.nixlore.dev>
In-Reply-To: <587815@nixpkgs.nixlore.dev>
References: <587815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587815/commits/fcb95bf0d2b9ee11bdddbef0536373a97c34513e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/session-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/session-desktop/package.nix b/pkgs/by-name/se/session-desktop/package.nix
index 3fb9880b1041..01c51c0fc1a7 100644
--- a/pkgs/by-name/se/session-desktop/package.nix
+++ b/pkgs/by-name/se/session-desktop/package.nix
@@ -95,13 +95,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "session-desktop";
-  version = "1.18.3";
+  version = "1.18.4";
   src = fetchFromGitHub {
     owner = "session-foundation";
     repo = "session-desktop";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-yhiQaqpuglaIoEwJeq4tgyVj5Cz+8xxhMaAmSxI+xdA=";
+    hash = "sha256-sEre5hlz/mNwOXhTk0nJu9tw2wIGxr+Fp4M/Y1zOfkg=";
   };
 
   # This upstream release's lockfile lacks integrity fields required by pnpm >= 10.34.1.
