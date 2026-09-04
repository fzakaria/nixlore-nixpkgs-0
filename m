From: "Samiser" <github@me.samiser.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] noctalia: 5.0.0-beta.8 -> 5.0.0-beta.9
Date: Fri, 04 Sep 2026 15:39:55 +0000
Message-ID: <559940.patch.cc7a7f514fe6@nixpkgs.nixlore.dev>
In-Reply-To: <559940@nixpkgs.nixlore.dev>
References: <559940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559940/commits/cc7a7f514fe64b1d67544700652800369ee6b456
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/noctalia-dev/noctalia/compare/v5.0.0-beta.8...v5.0.0-beta.9

Changelog: https://noctalia.dev/changelogs#v5.0.0-beta.9
(cherry picked from commit 96cf09d96bfa8647bbf16078cf1d89c35aa148ee)
---
 pkgs/by-name/no/noctalia/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/noctalia/package.nix b/pkgs/by-name/no/noctalia/package.nix
index 445d0e3dd69b..8eeeed588605 100644
--- a/pkgs/by-name/no/noctalia/package.nix
+++ b/pkgs/by-name/no/noctalia/package.nix
@@ -65,13 +65,13 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "noctalia";
-  version = "5.0.0-beta.8";
+  version = "5.0.0-beta.9";
 
   src = fetchFromGitHub {
     owner = "noctalia-dev";
     repo = "noctalia";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qy3Cheg/FQ9ZaBPTIgdq4IkmkNtC6XBpmtC8nT+wU/Y=";
+    hash = "sha256-O07tHqxugZ/XE/90kx/UCZ0YCbHSI88v2ct2ezuCKi4=";
   };
 
   strictDeps = true;
