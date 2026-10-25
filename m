From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatterino7: 7.5.5 -> 2.5.6
Date: Sun, 25 Oct 2026 14:46:57 +0000
Message-ID: <578826.patch.8d33fb499270@nixpkgs.nixlore.dev>
In-Reply-To: <578826@nixpkgs.nixlore.dev>
References: <578826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578826/commits/8d33fb4992709c7a66c2991b3e895d616539786d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SevenTV/chatterino7/compare/v7.5.5...v2.5.6

Changelog: https://github.com/SevenTV/chatterino7/blob/refs/tags/v2.5.6/CHANGELOG.c7.md
(cherry picked from commit 89829b7f053b6f8fee4606d9f87cc15552853487)
---
 pkgs/by-name/ch/chatterino7/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chatterino7/package.nix b/pkgs/by-name/ch/chatterino7/package.nix
index 1962dca7a695..111cb1760692 100644
--- a/pkgs/by-name/ch/chatterino7/package.nix
+++ b/pkgs/by-name/ch/chatterino7/package.nix
@@ -11,13 +11,13 @@
   (
     finalAttrs: _: {
       pname = "chatterino7";
-      version = "7.5.5";
+      version = "2.5.6";
 
       src = fetchFromGitHub {
         owner = "SevenTV";
         repo = "chatterino7";
         tag = "v${finalAttrs.version}";
-        hash = "sha256-GP6wZLYliTc2JnC5s4ddbxc9asz6Ntg/4LRH7X4QlOQ=";
+        hash = "sha256-ob/l1HMiwFXO8VoIx1vnVi7agU0bS0lgI9j2SC/aiWA=";
         fetchSubmodules = true;
         leaveDotGit = true;
         postFetch = ''
