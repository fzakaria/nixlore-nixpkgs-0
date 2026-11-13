From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jgmenu: 4.7.0 -> 4.7.1
Date: Fri, 13 Nov 2026 03:03:37 +0000
Message-ID: <587486.patch.854e016b530e@nixpkgs.nixlore.dev>
In-Reply-To: <587486@nixpkgs.nixlore.dev>
References: <587486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587486/commits/854e016b530e59f4d98e8c9d67728e2dd5e0c8da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jg/jgmenu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jg/jgmenu/package.nix b/pkgs/by-name/jg/jgmenu/package.nix
index ca60a44707bd..cdb12561c195 100644
--- a/pkgs/by-name/jg/jgmenu/package.nix
+++ b/pkgs/by-name/jg/jgmenu/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jgmenu";
-  version = "4.7.0";
+  version = "4.7.1";
 
   src = fetchFromGitHub {
     owner = "jgmenu";
     repo = "jgmenu";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-dgs4QMLWc0d/nqhuIpu9jkM19A2TatKKrDfMGa8twR4=";
+    sha256 = "sha256-2OqQ20W8wJ848NqXVxnkdQw0ZLc4Iawutv9MA46tgm8=";
   };
 
   nativeBuildInputs = [
