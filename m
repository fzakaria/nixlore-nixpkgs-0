From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] session-desktop: 1.18.4 -> 1.18.5
Date: Wed, 25 Nov 2026 22:02:00 +0000
Message-ID: <593314.patch.d590ffb7f732@nixpkgs.nixlore.dev>
In-Reply-To: <593314@nixpkgs.nixlore.dev>
References: <593314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593314/commits/d590ffb7f732f508f5462705f61c0bc466d4c246
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/session-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/session-desktop/package.nix b/pkgs/by-name/se/session-desktop/package.nix
index 01c51c0fc1a7..78ff4b2c8fce 100644
--- a/pkgs/by-name/se/session-desktop/package.nix
+++ b/pkgs/by-name/se/session-desktop/package.nix
@@ -95,13 +95,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "session-desktop";
-  version = "1.18.4";
+  version = "1.18.5";
   src = fetchFromGitHub {
     owner = "session-foundation";
     repo = "session-desktop";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-sEre5hlz/mNwOXhTk0nJu9tw2wIGxr+Fp4M/Y1zOfkg=";
+    hash = "sha256-xMLUnL/vv07fs7xs72eu8TlmRsxJ9OgImNJty+URcj4=";
   };
 
   # This upstream release's lockfile lacks integrity fields required by pnpm >= 10.34.1.
