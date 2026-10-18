From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libwacom-surface: update patches
Date: Sun, 18 Oct 2026 22:45:26 +0000
Message-ID: <575773.patch.c3c4c9795b88@nixpkgs.nixlore.dev>
In-Reply-To: <575773@nixpkgs.nixlore.dev>
References: <575773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575773/commits/c3c4c9795b8860fc78c6a6c6ed9fc97ba579d43b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwacom-surface/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libwacom-surface/package.nix b/pkgs/by-name/li/libwacom-surface/package.nix
index c4f308816a56..9b02832d31a6 100644
--- a/pkgs/by-name/li/libwacom-surface/package.nix
+++ b/pkgs/by-name/li/libwacom-surface/package.nix
@@ -8,8 +8,8 @@ let
   libwacom-surface = fetchFromGitHub {
     owner = "linux-surface";
     repo = "libwacom-surface";
-    tag = "v2.17.0-1";
-    hash = "sha256-0p68GMtQPlf/lX0Sl0VtttRODBKPMSeQOu3Le5JorSQ=";
+    tag = "v2.20.0-1";
+    hash = "sha256-3dts1RPfBN8nmJ344CPFKbNnzeFSJLeucg5rS3qgga0=";
   };
 in
 libwacom.overrideAttrs (prevAttrs: {
