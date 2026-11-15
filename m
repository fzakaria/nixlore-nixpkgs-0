From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fzssh: 1.5.0 -> 1.5.2
Date: Sun, 15 Nov 2026 14:37:59 +0000
Message-ID: <588614.patch.1986ea5b77a3@nixpkgs.nixlore.dev>
In-Reply-To: <588614@nixpkgs.nixlore.dev>
References: <588614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588614/commits/1986ea5b77a32e6abf48b8a1b0b35f7957fb62d9
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fz/fzssh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fz/fzssh/package.nix b/pkgs/by-name/fz/fzssh/package.nix
index 967b7e965ed2..fa0b1ac2cc6a 100644
--- a/pkgs/by-name/fz/fzssh/package.nix
+++ b/pkgs/by-name/fz/fzssh/package.nix
@@ -14,14 +14,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fzssh";
-  version = "1.5.0";
+  version = "1.5.2";
   __structuredAttrs = true;
 
   src = fetchurl {
     # Upstream download link was made unstable on purpose
     # See https://trac.filezilla-project.org/ticket/13186
     url = "https://sources.archlinux.org/other/packages/fzssh/fzssh-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Ionh58P8EdNyC2nua+5ASQwLPVvKIdfQYV38odgzeG0=";
+    hash = "sha256-zWy0VHEktEd/7g3U0nJsKgWd1QpGaAGERcXScp7AqEU=";
   };
 
   strictDeps = true;
