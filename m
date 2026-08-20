From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] still: 0.0.9 -> 0.0.10
Date: Thu, 20 Aug 2026 17:37:28 +0000
Message-ID: <554757.patch.1299311c014f@nixpkgs.nixlore.dev>
In-Reply-To: <554757@nixpkgs.nixlore.dev>
References: <554757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554757/commits/1299311c014fb24c66e401f7162b8268da82eb75
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 868d98f599d478a47b39abba13b1ba2d4705984e)
---
 pkgs/by-name/st/still/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/still/package.nix b/pkgs/by-name/st/still/package.nix
index f0459249b1d0..0539fd2a6eea 100644
--- a/pkgs/by-name/st/still/package.nix
+++ b/pkgs/by-name/st/still/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "still";
-  version = "0.0.9";
+  version = "0.0.10";
 
   src = fetchFromGitHub {
     owner = "faergeek";
     repo = "still";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bZo4SvBB5pSdvwxuE3+A2iz1um1kSZQ62chR0lOjpj8=";
+    hash = "sha256-4ysI2U4k93ccC8gRoA+AcgTamSIL1ficLfqS8bc8vlY=";
   };
 
   nativeBuildInputs = [
