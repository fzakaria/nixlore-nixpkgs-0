From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] git: use gpl2Only instead of the deprecated gpl2 alias
Date: Mon, 28 Sep 2026 17:43:36 +0000
Message-ID: <567961.patch.b3eace354915@nixpkgs.nixlore.dev>
In-Reply-To: <567961@nixpkgs.nixlore.dev>
References: <567961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567961/commits/b3eace354915ed041723550f160ca2551ff94d37
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git is licensed under GPL version 2 only (see COPYING), and
`lib.licenses.gpl2` is a deprecated alias.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gi/git/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 07dbbf0eac31..04e39d85fc93 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -648,7 +648,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://git-scm.com/";
     description = "Distributed version control system";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.gpl2Only;
     changelog = "https://github.com/git/git/blob/v${version}/Documentation/RelNotes/${version}.adoc";
 
     longDescription = ''
