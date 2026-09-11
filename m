From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] texpresso: 0.1-unstable-2026-04-02 -> 0.1-unstable-2026-07-22
Date: Fri, 11 Sep 2026 02:08:30 +0000
Message-ID: <562080.patch.099911f3ffa3@nixpkgs.nixlore.dev>
In-Reply-To: <562080@nixpkgs.nixlore.dev>
References: <562080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562080/commits/099911f3ffa38b6cb5817dc5dd99495e2f93a481
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/let-def/texpresso/blob/main/CHANGELOG.md
---
 pkgs/by-name/te/texpresso/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/texpresso/package.nix b/pkgs/by-name/te/texpresso/package.nix
index b8f4438f32f7..de2dee6bf272 100644
--- a/pkgs/by-name/te/texpresso/package.nix
+++ b/pkgs/by-name/te/texpresso/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "texpresso";
-  version = "0.1-unstable-2026-04-02";
+  version = "0.1-unstable-2026-07-22";
 
   src = fetchFromGitHub {
     owner = "let-def";
     repo = "texpresso";
-    rev = "96f008c94ece067fac8e896d0ab1808c948a4dd3";
-    hash = "sha256-ew7n3Sp4uYLv5jijRW2rRM9s63TQCeFgKXmmBXdYjx4=";
+    rev = "e8df7709077b2f86f6e16e6c86ceefb86de06f8d";
+    hash = "sha256-ijQwoQIJ6CsAd7eY9kkK2aHO/5FRFP5/tE6H9R/pngY=";
   };
 
   postPatch = ''
