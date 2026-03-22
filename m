From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL_net: 1.2.8-unstable-2025-04-21 -> 1.2.8-unstable-2026-03-17
Date: Sun, 22 Mar 2026 21:46:14 +0000
Message-ID: <502315.patch.7caf6f20856a@nixpkgs.nixlore.dev>
In-Reply-To: <502315@nixpkgs.nixlore.dev>
References: <502315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502315/commits/7caf6f20856abaa0c21345296721f013399933ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_net/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/SDL_net/package.nix b/pkgs/by-name/sd/SDL_net/package.nix
index 01be8499391f..bab41eca2a78 100644
--- a/pkgs/by-name/sd/SDL_net/package.nix
+++ b/pkgs/by-name/sd/SDL_net/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SDL_net";
-  version = "1.2.8-unstable-2025-04-21";
+  version = "1.2.8-unstable-2026-03-17";
 
   src = fetchFromGitHub {
     owner = "libsdl-org";
     repo = "SDL_net";
-    rev = "e2e041b81747bc01b2c5fb3757a082e525e5d25b";
-    hash = "sha256-Nk1OoCIrHMABHuPrJHMlLyyR73px/Xikgz40RpDfonw=";
+    rev = "cd5a2ebdea1a15b27f503cc7ffdcaf056d047b73";
+    hash = "sha256-z3bJYf3PzS0ydoeL0Ay0HOZ9ImKZMyLbVZhD+u5BD6w=";
   };
 
   nativeBuildInputs = [
