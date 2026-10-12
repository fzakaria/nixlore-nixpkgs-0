From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abcmidi: 2026.06.16 -> 2026.10.09
Date: Mon, 12 Oct 2026 21:33:10 +0000
Message-ID: <573387.patch.1cef1666fe2b@nixpkgs.nixlore.dev>
In-Reply-To: <573387@nixpkgs.nixlore.dev>
References: <573387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573387/commits/1cef1666fe2b3001ceb6f120f7d49dbac3038a9c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sshlien/abcmidi/compare/2026.06.16...2026.10.09
---
 pkgs/by-name/ab/abcmidi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ab/abcmidi/package.nix b/pkgs/by-name/ab/abcmidi/package.nix
index cb4be65be820..c04d47e4f4eb 100644
--- a/pkgs/by-name/ab/abcmidi/package.nix
+++ b/pkgs/by-name/ab/abcmidi/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "abcmidi";
-  version = "2026.06.16";
+  version = "2026.10.09";
 
   src = fetchFromGitHub {
     owner = "sshlien";
     repo = "abcmidi";
     tag = finalAttrs.version;
-    hash = "sha256-GkCvIZSspqwV3Q0+GZh08pQt5RFgPTdJ4fS9OaV+jXs=";
+    hash = "sha256-VHW/5v8XvbA1gXFyGyvKNoFOfoa35nCKJWVjH3G/v84=";
   };
 
   # TODO: remove once https://github.com/sshlien/abcmidi/pull/15 merged
