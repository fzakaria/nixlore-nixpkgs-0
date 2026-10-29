From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] fzssh: 1.4.0 -> 1.5.0
Date: Thu, 29 Oct 2026 10:16:30 +0000
Message-ID: <580451.patch.ac94456d4a9c@nixpkgs.nixlore.dev>
In-Reply-To: <580451@nixpkgs.nixlore.dev>
References: <580451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580451/commits/ac94456d4a9c88c3feede383940ead848be417a8
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://lib.filezilla-project.org/ (NEWS in tarball)

Requires libfilezilla >= 0.58.0. Also drop unused autotools-era inputs.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fz/fzssh/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fz/fzssh/package.nix b/pkgs/by-name/fz/fzssh/package.nix
index 482ab10f5a1d..d2ab5d4d3ccb 100644
--- a/pkgs/by-name/fz/fzssh/package.nix
+++ b/pkgs/by-name/fz/fzssh/package.nix
@@ -9,24 +9,18 @@
   pkg-config,
   stdenv,
   testers,
-
-  autoreconfHook,
-  gettext,
-  gnutls,
-  libiconv,
-  libxcrypt,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fzssh";
-  version = "1.4.0";
+  version = "1.5.0";
   __structuredAttrs = true;
 
   src = fetchurl {
     # Upstream download link was made unstable on purpose
     # See https://trac.filezilla-project.org/ticket/13186
     url = "https://sources.archlinux.org/other/packages/fzssh/fzssh-${finalAttrs.version}.tar.xz";
-    hash = "sha256-DFMXgpg2RATh/kzj1QJnzxI45StBSmpTNWvEOzeBEzg=";
+    hash = "sha256-Ionh58P8EdNyC2nua+5ASQwLPVvKIdfQYV38odgzeG0=";
   };
 
   strictDeps = true;
