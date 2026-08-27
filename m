From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lilypond: enable structuredAttrs
Date: Thu, 27 Aug 2026 11:11:41 +0000
Message-ID: <557022.patch.e3cfdb2f060e@nixpkgs.nixlore.dev>
In-Reply-To: <557022@nixpkgs.nixlore.dev>
References: <557022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557022/commits/e3cfdb2f060ee80e3655376d40a90dd24ab4ae9a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lilypond/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/lilypond/package.nix b/pkgs/by-name/li/lilypond/package.nix
index 7e1265019c13..1bf87b76cbb5 100644
--- a/pkgs/by-name/li/lilypond/package.nix
+++ b/pkgs/by-name/li/lilypond/package.nix
@@ -131,6 +131,8 @@ stdenv.mkDerivation (finalAttrs: {
   # documentation makefile uses "out" for different purposes, hence we explicitly set it to an empty string
   makeFlags = [ "out=" ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Music typesetting system";
     homepage = "https://lilypond.org/";
