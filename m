From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] session-desktop: remove unused args
Date: Mon, 06 Jul 2026 17:42:57 +0000
Message-ID: <539023.patch.9b590921c538@nixpkgs.nixlore.dev>
In-Reply-To: <539023@nixpkgs.nixlore.dev>
References: <539023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539023/commits/9b590921c538ddc9f1b64765c4a12d8ebc5b7494
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/session-desktop/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/se/session-desktop/package.nix b/pkgs/by-name/se/session-desktop/package.nix
index c25c9ed69c06..cabd907dee6e 100644
--- a/pkgs/by-name/se/session-desktop/package.nix
+++ b/pkgs/by-name/se/session-desktop/package.nix
@@ -6,21 +6,16 @@
   copyDesktopItems,
   stdenv,
   makeWrapper,
-  fetchpatch,
   replaceVars,
   pnpm_10,
   fetchPnpmDeps,
   pnpmConfigHook,
-  rustPlatform,
   nodejs,
   electron,
   jq,
   tsx,
   python3,
-  git,
   cmake,
-  openssl,
-  tcl,
   xcodebuild,
   cctools,
   darwin,
