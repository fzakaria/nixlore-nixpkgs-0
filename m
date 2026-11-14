From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libslirp: 4.9.6 -> 4.9.7
Date: Sat, 14 Nov 2026 01:21:11 +0000
Message-ID: <587924.patch.5942bfbd1181@nixpkgs.nixlore.dev>
In-Reply-To: <587924@nixpkgs.nixlore.dev>
References: <587924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587924/commits/5942bfbd118186a665b6445e774d06f299cf20af
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.freedesktop.org/slirp/libslirp/-/raw/v4.9.7/CHANGELOG.md

diff: https://gitlab.freedesktop.org/slirp/libslirp/-/compare/v4.9.6...v4.9.7
(cherry picked from commit 7a088bd729cc020b2cc52c09a8edcab2e3f35c90)
---
 pkgs/by-name/li/libslirp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libslirp/package.nix b/pkgs/by-name/li/libslirp/package.nix
index e13abc1395fd..a8a73d8b2168 100644
--- a/pkgs/by-name/li/libslirp/package.nix
+++ b/pkgs/by-name/li/libslirp/package.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libslirp";
-  version = "4.9.6";
+  version = "4.9.7";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "slirp";
     repo = "libslirp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nfR5eQrcpbkmn2tx/8l649NVPOsIFSFSBkW/vw0meCM=";
+    hash = "sha256-pgqZ2bToa6GvUhrql7b/+jxO20vvduFsSYciXztU9F4=";
   };
 
   separateDebugInfo = true;
