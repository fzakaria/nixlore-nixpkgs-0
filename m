From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pa-notify: 1.6.1 -> 1.6.3
Date: Mon, 30 Nov 2026 18:26:57 +0000
Message-ID: <595699.patch.f98e8c485283@nixpkgs.nixlore.dev>
In-Reply-To: <595699@nixpkgs.nixlore.dev>
References: <595699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595699/commits/f98e8c4852835637fd7034191554c72c3ef126fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pa-notify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pa-notify/package.nix b/pkgs/by-name/pa/pa-notify/package.nix
index f01d07992623..f6cdd2cee44d 100644
--- a/pkgs/by-name/pa/pa-notify/package.nix
+++ b/pkgs/by-name/pa/pa-notify/package.nix
@@ -11,13 +11,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "pa-notify";
-  version = "1.6.1";
+  version = "1.6.3";
 
   src = fetchFromGitHub {
     owner = "ikrivosheev";
     repo = "pa-notify";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-8wWRW92UyYQOHlE8WK6NR6xQ6qtrwPIakr0Df+dvzm0=";
+    hash = "sha256-gFF4DdQc/B6RyPe8M3p9gL/cdjF9gv2Lvn7Wpy0KwFk=";
   };
 
   nativeBuildInputs = [
